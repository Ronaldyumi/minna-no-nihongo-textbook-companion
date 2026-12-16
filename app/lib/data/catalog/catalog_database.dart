import 'package:drift/drift.dart';

part 'catalog_database.g.dart';

typedef CatalogEntry = ({
  String courseId,
  String courseTitle,
  String? levelId,
  String? levelTitle,
  String? lessonId,
  String? lessonTitle,
  bool completed,
});

@DriftDatabase(include: {'catalog.drift'})
class CatalogDatabase extends _$CatalogDatabase {
  CatalogDatabase(super.executor);

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) => m.createAll(),
    onUpgrade: (m, from, to) async {
      if (to != 3 || from < 1 || from >= to) {
        throw StateError('Unsupported catalog migration.');
      }
      await transaction(() async {
        if (from == 1) await m.createTable(lessonProgress);
        await m.createTable(reviewItems);
      });
    },
    beforeOpen: (_) async {
      await customStatement('PRAGMA foreign_keys = ON');
      if ((await customSelect(
            'PRAGMA foreign_keys',
          ).getSingle()).read<int>('foreign_keys') !=
          1) {
        throw StateError('Catalog database requires active foreign keys.');
      }
    },
  );

  Future<List<Lesson>> lessonsInLevel(String levelId) =>
      (select(lessons)
            ..where((row) => row.levelId.equals(levelId))
            ..orderBy([(row) => OrderingTerm.asc(row.position)]))
          .get();

  Future<List<CatalogEntry>> readCatalog() async {
    final rows = await customSelect('''
      SELECT c.id AS course_id, c.title AS course_title,
             l.id AS level_id, l.title AS level_title,
             s.id AS lesson_id, s.title AS lesson_title, p.lesson_id IS NOT NULL AS completed
      FROM courses c
      LEFT JOIN course_levels l ON l.course_id = c.id
      LEFT JOIN lessons s ON s.level_id = l.id
      LEFT JOIN lesson_progress p ON p.lesson_id = s.id
      ORDER BY c.id, l.position, s.position
    ''').get();
    return [
      for (final row in rows)
        (
          courseId: row.read<String>('course_id'),
          courseTitle: row.read<String>('course_title'),
          levelId: row.readNullable<String>('level_id'),
          levelTitle: row.readNullable<String>('level_title'),
          lessonId: row.readNullable<String>('lesson_id'),
          lessonTitle: row.readNullable<String>('lesson_title'),
          completed: row.read<bool>('completed'),
        ),
    ];
  }

  Future<void> saveExercise(
    String lessonId,
    List<bool> results,
    DateTime now,
  ) async {
    await transaction(() async {
      for (final (index, correct) in results.indexed) {
        final row = ReviewItemsCompanion.insert(
          lessonId: lessonId,
          questionIndex: index,
          stage: correct ? 1 : 0,
          dueAtUtcMs: (correct ? now.add(const Duration(days: 1)) : now)
              .millisecondsSinceEpoch,
        );
        final target = into(reviewItems);
        if (correct) {
          await target.insert(row, mode: InsertMode.insertOrIgnore);
        } else {
          await target.insertOnConflictUpdate(row);
        }
      }
      if (results.every((result) => result)) {
        await into(lessonProgress).insert(
          LessonProgressCompanion.insert(
            lessonId: lessonId,
            completedAtUtcMs: now.millisecondsSinceEpoch,
          ),
          mode: InsertMode.insertOrIgnore,
        );
      }
    });
  }

  Future<List<ReviewItem>> dueReviews(DateTime now) =>
      (select(reviewItems)
            ..where(
              (q) => q.dueAtUtcMs.isSmallerOrEqualValue(
                now.millisecondsSinceEpoch,
              ),
            )
            ..orderBy([
              (q) => OrderingTerm.asc(q.dueAtUtcMs),
              (q) => OrderingTerm.asc(q.lessonId),
              (q) => OrderingTerm.asc(q.questionIndex),
            ]))
          .get();

  Future<void> answerReview(ReviewItem item, bool correct, DateTime now) async {
    final stage = correct ? (item.stage + 1).clamp(1, 4) : 0;
    const days = [0, 1, 3, 7, 14];
    final count =
        await (update(reviewItems)..where(
              (q) =>
                  q.lessonId.equals(item.lessonId) &
                  q.questionIndex.equals(item.questionIndex) &
                  q.stage.equals(item.stage) &
                  q.dueAtUtcMs.equals(item.dueAtUtcMs) &
                  q.dueAtUtcMs.isSmallerOrEqualValue(
                    now.millisecondsSinceEpoch,
                  ),
            ))
            .write(
              ReviewItemsCompanion(
                stage: Value(stage),
                dueAtUtcMs: Value(
                  now.add(Duration(days: days[stage])).millisecondsSinceEpoch,
                ),
              ),
            );
    if (count != 1) throw StateError('Review item has changed or is not due.');
  }

  Future<void> recordCompletion(String lessonId, DateTime completedAt) async {
    await into(lessonProgress).insertOnConflictUpdate(
      LessonProgressCompanion.insert(
        lessonId: lessonId,
        completedAtUtcMs: completedAt.toUtc().millisecondsSinceEpoch,
      ),
    );
  }
}
