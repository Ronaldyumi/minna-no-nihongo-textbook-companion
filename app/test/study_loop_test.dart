import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_database.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/intro_lesson.dart';
import 'package:sqlite3/sqlite3.dart' as sqlite;

void main() {
  test('every declared bundled lesson parses and grades correctly', () {
    for (final lesson in bundledLessons) {
      final source = File('assets/lessons/${lesson.asset}').readAsStringSync();
      final content = IntroLesson.parse(source, expectedId: lesson.id);
      expect(
        content.grade(content.questions.map((q) => q.answer).toList()),
        everyElement(isTrue),
      );
    }
  });

  test(
    'a wrong answer is due immediately and never marks the lesson complete',
    () async {
      final db = CatalogDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      final noon = DateTime.utc(2026, 12, 15, 12);
      await installBundledLessons(db);
      await db.saveExercise(introLessonId, [false, true, true], noon);
      expect(
        (await db.readCatalog()).map((entry) => entry.completed),
        List.filled(bundledLessons.length, false),
      );
      final [wrong] = await db.dueReviews(noon);
      expect(wrong.questionIndex, 0);
      await db.saveExercise(introLessonId, [true, true, true], noon);
      final firstStamp =
          (await db.select(db.lessonProgress).getSingle()).completedAtUtcMs;
      expect(firstStamp, noon.millisecondsSinceEpoch);
      await db.saveExercise(introLessonId, [
        true,
        true,
        true,
      ], noon.add(const Duration(minutes: 1)));
      expect(
        (await db.select(db.lessonProgress).getSingle()).completedAtUtcMs,
        firstStamp,
      );
      final [stillDue] = await db.dueReviews(noon);
      expect(stillDue, wrong);
      await db.answerReview(stillDue, true, noon);
      expect(await db.dueReviews(noon), isEmpty);
      await expectLater(
        db.answerReview(stillDue, true, noon),
        throwsStateError,
      );
      final tomorrow = noon.add(const Duration(days: 1));
      final items = await db.dueReviews(tomorrow);
      expect(items.length, 3);
      await db.answerReview(items.first, true, tomorrow);
      final promoted = (await db.select(db.reviewItems).get()).firstWhere(
        (row) => row.questionIndex == items.first.questionIndex,
      );
      expect(promoted.stage, 2);
      expect(
        promoted.dueAtUtcMs,
        tomorrow.add(const Duration(days: 3)).millisecondsSinceEpoch,
      );
    },
  );

  test(
    'a v2 database upgrades without replacing lesson 1 completion',
    () async {
      final folder = Directory.systemTemp.createTempSync('mnn_upgrade_v2_');
      addTearDown(() => folder.deleteSync(recursive: true));
      final file = File('${folder.path}/catalog.sqlite');
      final db = sqlite.sqlite3.open(file.path);
      try {
        final schema = File('lib/data/catalog/catalog.drift')
            .readAsStringSync();
        db.execute(
          schema.substring(0, schema.indexOf('CREATE TABLE review_items')),
        );
        db.execute(
          "INSERT INTO courses VALUES ('original-japanese-basics', 'Original Japanese basics')",
        );
        db.execute(
          "INSERT INTO course_levels VALUES ('original-beginner', 'original-japanese-basics', 'Beginner', 1)",
        );
        db.execute(
          "INSERT INTO lessons VALUES ('original-intro-01', 'original-beginner', 'Introducing yourself', 1)",
        );
        db.execute(
          "INSERT INTO lesson_progress VALUES ('original-intro-01', 123456)",
        );
        db.execute('PRAGMA user_version = 2');
      } finally {
        db.close();
      }
      final upgraded = CatalogDatabase(NativeDatabase(file));
      try {
        await installBundledLessons(upgraded);
        expect((await upgraded.readCatalog()).map((entry) => entry.completed), [
          true,
          ...List.filled(bundledLessons.length - 1, false),
        ]);
        expect(
          (await upgraded.select(upgraded.lessonProgress).getSingle())
              .completedAtUtcMs,
          123456,
        );
        expect(await upgraded.dueReviews(DateTime.utc(2026)), isEmpty);
      } finally {
        await upgraded.close();
      }
    },
  );
}
