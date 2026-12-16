import 'dart:io';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_database.dart';
import 'package:minna_no_nihongo_learning_app/data/catalog/catalog_native.dart';

import 'support/catalog_v1.dart';

const syntheticCourse = CoursesCompanion(
  id: Value('c1'),
  title: Value('Test course'),
);

void main() {
  late Directory scratch;
  late File file;

  setUp(() async {
    scratch = await Directory.systemTemp.createTemp('mnn_catalog_test_');
    file = File('${scratch.path}${Platform.pathSeparator}catalog.sqlite');
  });

  tearDown(() => scratch.delete(recursive: true));

  Future<void> seed(CatalogDatabase database) async {
    await database.transaction(() async {
      await database.into(database.courses).insert(syntheticCourse);
      await database
          .into(database.courseLevels)
          .insert(
            CourseLevelsCompanion.insert(
              id: 'l1',
              courseId: 'c1',
              title: 'Test level',
              position: 1,
            ),
          );
      for (final order in [2, 1]) {
        await database
            .into(database.lessons)
            .insert(
              LessonsCompanion.insert(
                id: 'u$order',
                levelId: 'l1',
                title: 'Test lesson $order',
                position: order,
              ),
            );
      }
    });
  }

  test(
    'fresh version 3 catalog and progress survive closing and reopening',
    () async {
      final stamp = DateTime.parse('2026-12-15T14:00:00+08:00');
      final first = openNativeCatalog(file);
      try {
        expect(
          (await first.customSelect('PRAGMA user_version').getSingle())
              .read<int>('user_version'),
          3,
        );
        await seed(first);
        await first.recordCompletion('u1', stamp);
        await first.recordCompletion(
          'u1',
          stamp.add(const Duration(seconds: 1)),
        );
      } finally {
        await first.close();
      }
      expect(await file.length(), greaterThan(0));
      final reopened = openNativeCatalog(file);
      try {
        expect((await reopened.lessonsInLevel('l1')).map((row) => row.id), [
          'u1',
          'u2',
        ]);
        final displayed = await reopened.readCatalog();
        expect(displayed.map((entry) => entry.lessonTitle), [
          'Test lesson 1',
          'Test lesson 2',
        ]);
        expect(displayed.map((entry) => entry.completed), [true, false]);
        expect(displayed.first.courseTitle, 'Test course');
        expect(displayed.first.levelTitle, 'Test level');
        final progress = await reopened
            .select(reopened.lessonProgress)
            .getSingle();
        expect(progress.lessonId, 'u1');
        expect(progress.completedAtUtcMs, stamp.millisecondsSinceEpoch + 1000);
      } finally {
        await reopened.close();
      }
    },
  );

  test(
    'foreign keys, restricted deletion and ordered sibling uniqueness',
    () async {
      final db = openNativeCatalog(file);
      try {
        await seed(db);
        Matcher rejects(String constraint) => throwsA(
          isA<Exception>().having(
            (e) => e.toString(),
            'SQLite constraint',
            contains(constraint),
          ),
        );
        await expectLater(
          db.recordCompletion('missing', DateTime.utc(2026)),
          rejects('FOREIGN KEY constraint failed'),
        );
        await expectLater(
          db
              .into(db.lessons)
              .insert(
                LessonsCompanion.insert(
                  id: 'bad',
                  levelId: 'missing',
                  title: 'Orphan',
                  position: 1,
                ),
              ),
          rejects('FOREIGN KEY constraint failed'),
        );
        await expectLater(
          db
              .into(db.lessons)
              .insert(
                LessonsCompanion.insert(
                  id: 'dup',
                  levelId: 'l1',
                  title: 'Duplicate order',
                  position: 1,
                ),
              ),
          rejects('UNIQUE constraint failed'),
        );
        await expectLater(
          db
              .into(db.lessons)
              .insert(
                LessonsCompanion.insert(
                  id: 'zero',
                  levelId: 'l1',
                  title: 'Invalid order',
                  position: 0,
                ),
              ),
          rejects('CHECK constraint failed'),
        );
        await db.recordCompletion('u1', DateTime.utc(2026));
        await expectLater(
          db.delete(db.courses).go(),
          rejects('FOREIGN KEY constraint failed'),
        );
        await expectLater(
          db.delete(db.lessons).go(),
          rejects('FOREIGN KEY constraint failed'),
        );
        expect(
          await db.customSelect('PRAGMA foreign_key_check').get(),
          isEmpty,
        );
      } finally {
        await db.close();
      }
    },
  );

  test('v1 → v3 preserves records and matches the fresh v3 schema', () async {
    final v1 = CatalogV1(NativeDatabase(file));
    try {
      await v1.seed();
      expect(
        (await v1.customSelect('PRAGMA user_version').getSingle()).read<int>(
          'user_version',
        ),
        1,
      );
    } finally {
      await v1.close();
    }
    final upgraded = openNativeCatalog(file);
    Future<Map<String, List<Map<String, Object?>>>> snapshot(
      CatalogDatabase db,
    ) async {
      final schema = <String, List<Map<String, Object?>>>{};
      for (final table in [
        'courses',
        'course_levels',
        'lessons',
        'lesson_progress',
        'review_items',
      ]) {
        for (final pragma in ['table_info', 'foreign_key_list', 'index_list']) {
          final sql = 'PRAGMA $pragma("$table")';
          schema[sql] = (await db.customSelect(sql).get())
              .map((row) => row.data)
              .toList();
        }
      }
      return schema;
    }

    final Map<String, List<Map<String, Object?>>> migratedSchema;
    try {
      expect((await upgraded.lessonsInLevel('stage1')).map((row) => row.id), [
        'unit1',
        'unit2',
      ]);
      expect(await upgraded.select(upgraded.lessonProgress).get(), isEmpty);
      await upgraded.recordCompletion('unit1', DateTime.utc(2026));
      expect(
        (await upgraded.customSelect('PRAGMA user_version').getSingle())
            .read<int>('user_version'),
        3,
      );
      migratedSchema = await snapshot(upgraded);
    } finally {
      await upgraded.close();
    }
    final fresh = CatalogDatabase(NativeDatabase.memory());
    try {
      expect(migratedSchema, await snapshot(fresh));
    } finally {
      await fresh.close();
    }
  });
}
