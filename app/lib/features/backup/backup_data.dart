import 'dart:convert';

import '../../data/catalog/catalog_database.dart';
import '../lessons/application/intro_lesson.dart';

typedef SavedLesson = ({String id, int completed});
typedef SavedReview = ({String id, int question, int stage, int due});
typedef BackupData = ({List<SavedLesson> lessons, List<SavedReview> reviews});

const maxBackupLength = 65536;
const _backupFormat = 'mnn-learning-progress';

String encodeBackup(BackupData backup) =>
    const JsonEncoder.withIndent('  ').convert({
      'format': _backupFormat,
      'version': 1,
      'lessons': [
        for (final row in backup.lessons)
          {'id': row.id, 'completed': row.completed},
      ],
      'reviews': [
        for (final row in backup.reviews)
          {
            'id': row.id,
            'question': row.question,
            'stage': row.stage,
            'due': row.due,
          },
      ],
    });

BackupData parseBackup(String source) {
  const invalid = FormatException('Invalid or unsupported learning backup');
  if (source.length > maxBackupLength) throw invalid;
  final map = jsonDecode(source);
  if (map is! Map<String, dynamic> ||
      map['format'] != _backupFormat ||
      map['version'] is! int ||
      map['version'] != 1) {
    throw invalid;
  }
  final lessons = <SavedLesson>[];
  final reviews = <SavedReview>[];
  final usedLessons = <String>{};
  final usedQuestions = <(String, int)>{};
  int number(Object? value, int max) {
    if (value is! int || value < 0 || value > max) throw invalid;
    return value;
  }

  String id(dynamic row) {
    if (row is! Map<String, dynamic> ||
        row['id'] is! String ||
        lessonNumber(row['id'] as String) == 0) {
      throw invalid;
    }
    return row['id'] as String;
  }

  final completionInput = map['lessons'];
  final reviewInput = map['reviews'];
  if (completionInput is! List ||
      reviewInput is! List ||
      completionInput.length > bundledLessons.length ||
      reviewInput.length > bundledLessons.length * 3) {
    throw invalid;
  }
  const lastAllowed = 4102444800000; // calendar year 2100 in UTC
  for (final row in completionInput) {
    final key = id(row);
    if (!usedLessons.add(key)) throw invalid;
    lessons.add((id: key, completed: number(row['completed'], lastAllowed)));
  }
  for (final row in reviewInput) {
    final key = id(row), question = number(row['question'], 2);
    if (!usedQuestions.add((key, question))) throw invalid;
    reviews.add((
      id: key,
      question: question,
      stage: number(row['stage'], 4),
      due: number(row['due'], lastAllowed),
    ));
  }
  return (
    lessons: List.unmodifiable(lessons),
    reviews: List.unmodifiable(reviews),
  );
}

Future<BackupData> exportBackup(CatalogDatabase db) => db.transaction(() async {
  final lessons = await db.select(db.lessonProgress).get();
  final reviews = await db.select(db.reviewItems).get();
  return (
    lessons: [
      for (final row in lessons)
        if (lessonNumber(row.lessonId) > 0)
          (id: row.lessonId, completed: row.completedAtUtcMs),
    ],
    reviews: [
      for (final row in reviews)
        if (lessonNumber(row.lessonId) > 0)
          (
            id: row.lessonId,
            question: row.questionIndex,
            stage: row.stage,
            due: row.dueAtUtcMs,
          ),
    ],
  );
});

Future<({int lessons, int reviews})> mergeBackup(
  CatalogDatabase db,
  BackupData backup,
) => db.transaction(() async {
  await installBundledLessons(db);
  final existing = await exportBackup(db);
  final lessons = existing.lessons.map((row) => row.id).toSet();
  final reviews = existing.reviews.map((row) => (row.id, row.question)).toSet();
  var l = 0, r = 0;
  for (final row in backup.lessons) {
    if (!lessons.add(row.id)) continue;
    await db
        .into(db.lessonProgress)
        .insert(
          LessonProgressCompanion.insert(
            lessonId: row.id,
            completedAtUtcMs: row.completed,
          ),
        );
    l++;
  }
  for (final row in backup.reviews) {
    if (!reviews.add((row.id, row.question))) continue;
    await db
        .into(db.reviewItems)
        .insert(
          ReviewItemsCompanion.insert(
            lessonId: row.id,
            questionIndex: row.question,
            stage: row.stage,
            dueAtUtcMs: row.due,
          ),
        );
    r++;
  }
  return (lessons: l, reviews: r);
});
