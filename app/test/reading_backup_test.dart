import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_database.dart';
import 'package:minna_no_nihongo_learning_app/features/backup/backup_data.dart';
import 'package:minna_no_nihongo_learning_app/features/reading/reading_page.dart';
import 'package:minna_no_nihongo_learning_app/features/lessons/application/intro_lesson.dart';

void main() {
  test('reading bundle covers three passages and six questions', () {
    final input = File('assets/lessons/reading.v1.json').readAsStringSync();
    expect(parseReading(input), hasLength(3));
    expect(
      () => parseReading(input.replaceFirst('"version": 1', '"version": 2')),
      throwsFormatException,
    );
  });
  test('backup validates ids, duplicate rows and version', () {
    final input = encodeBackup((
      lessons: [(id: introLessonId, completed: 1)],
      reviews: [],
    ));
    expect(parseBackup(input).lessons.single.completed, 1);
    expect(
      () => parseBackup(input.replaceFirst(introLessonId, 'unknown')),
      throwsFormatException,
    );
    expect(
      () => parseBackup(input.replaceFirst('"version": 1', '"version": 9')),
      throwsFormatException,
    );
    final duplicate = encodeBackup((
      lessons: [
        (id: introLessonId, completed: 1),
        (id: introLessonId, completed: 2),
      ],
      reviews: [],
    ));
    expect(() => parseBackup(duplicate), throwsFormatException);
  });
  test(
    'merge adds missing data without replacing an existing record',
    () async {
      final db = CatalogDatabase(NativeDatabase.memory());
      addTearDown(db.close);
      await installBundledLessons(db);
      await db.recordCompletion(
        introLessonId,
        DateTime.fromMillisecondsSinceEpoch(100),
      );
      final backup = parseBackup(
        encodeBackup((
          lessons: [
            (id: introLessonId, completed: 5),
            (id: 'original-objects-02', completed: 120),
          ],
          reviews: [(id: introLessonId, question: 1, stage: 0, due: 20)],
        )),
      );
      expect(await mergeBackup(db, backup), (lessons: 1, reviews: 1));
      expect(await mergeBackup(db, backup), (lessons: 0, reviews: 0));
      expect(
        (await exportBackup(db)).lessons
            .firstWhere((row) => row.id == introLessonId)
            .completed,
        100,
      );
    },
  );
}
