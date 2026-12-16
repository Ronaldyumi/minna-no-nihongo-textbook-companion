import 'dart:convert';
import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_database.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/intro_lesson.dart';

void main() {
  final source = File('assets/lessons/self-introduction.v1.json')
      .readAsStringSync();

  test('bundled original lesson has three choices per question and grades each one', () {
    final lesson = IntroLesson.parse(source);
    expect(lesson.examples.length, 3);
    expect(lesson.questions.every((q) => q.choices.length == 3), isTrue);
    expect(lesson.grade([0, 2, 1]), [true, true, true]);
    expect(lesson.grade([1, 2, 1]), [false, true, true]);
    expect(() => lesson.grade([0, null, 1]), throwsArgumentError);
    expect(() => lesson.grade([0, 3, 1]), throwsArgumentError);
  });

  test('rejects an unknown content version or an invalid answer index', () {
    final invalidVersion = jsonDecode(source) as Map<String, dynamic>;
    invalidVersion['version'] = 2;
    expect(
      () => IntroLesson.parse(jsonEncode(invalidVersion)),
      throwsFormatException,
    );
    final invalidQuestion = jsonDecode(source) as Map<String, dynamic>;
    (invalidQuestion['questions'] as List).first['answer'] = 3;
    expect(
      () => IntroLesson.parse(jsonEncode(invalidQuestion)),
      throwsFormatException,
    );
  });

  test('installing original lesson is idempotent and does not overwrite completion', () async {
    final database = CatalogDatabase(NativeDatabase.memory());
    try {
      expect(await database.readCatalog(), isEmpty);
      await installIntroLesson(database);
      final [entry] = await database.readCatalog();
      expect(entry.lessonId, introLessonId);
      expect(entry.completed, isFalse);
      await database.recordCompletion(
        introLessonId,
        DateTime.utc(2026, 12, 15),
      );
      await installIntroLesson(database);
      final [reopened] = await database.readCatalog();
      expect(reopened.lessonId, introLessonId);
      expect(reopened.completed, isTrue);
    } finally {
      await database.close();
    }
  });
}
