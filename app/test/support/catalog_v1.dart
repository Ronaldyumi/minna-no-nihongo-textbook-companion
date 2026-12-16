import 'package:drift/drift.dart';

// Frozen test-only version 1 schema. Never use it for the app's own data.
class CatalogV1 extends GeneratedDatabase {
  CatalogV1(super.executor);

  @override
  int get schemaVersion => 1;

  @override
  Iterable<TableInfo<Table, Object?>> get allTables => const [];

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (_) async {
      await transaction(() async {
        await customStatement('''
          CREATE TABLE courses (
            id TEXT NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0),
            title TEXT NOT NULL CHECK (length(trim(title)) > 0)
          )
        ''');
        await customStatement('''
          CREATE TABLE course_levels (
            id TEXT NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0),
            course_id TEXT NOT NULL REFERENCES courses (id) ON DELETE RESTRICT,
            title TEXT NOT NULL CHECK (length(trim(title)) > 0),
            position INTEGER NOT NULL CHECK (position > 0),
            UNIQUE (course_id, position)
          )
        ''');
        await customStatement('''
          CREATE TABLE lessons (
            id TEXT NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0),
            level_id TEXT NOT NULL REFERENCES course_levels (id) ON DELETE RESTRICT,
            title TEXT NOT NULL CHECK (length(trim(title)) > 0),
            position INTEGER NOT NULL CHECK (position > 0),
            UNIQUE (level_id, position)
          )
        ''');
      });
    },
  );

  Future<void> seed() async {
    await transaction(() async {
      await customStatement(
        "INSERT INTO courses VALUES ('synthetic', 'Synthetic course')",
      );
      await customStatement(
        "INSERT INTO course_levels VALUES ('stage1', 'synthetic', 'Synthetic level', 1)",
      );
      await customStatement(
        "INSERT INTO lessons VALUES ('unit2', 'stage1', 'Synthetic second lesson', 2)",
      );
      await customStatement(
        "INSERT INTO lessons VALUES ('unit1', 'stage1', 'Synthetic first lesson', 1)",
      );
    });
  }
}
