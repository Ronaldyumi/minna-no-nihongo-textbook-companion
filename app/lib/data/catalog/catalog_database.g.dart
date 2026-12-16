// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'catalog_database.dart';

// ignore_for_file: type=lint
class Courses extends Table with TableInfo<Courses, Course> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Courses(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0)',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(title)) > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [id, title];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'courses';
  @override
  VerificationContext validateIntegrity(
    Insertable<Course> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  Course map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Course(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
    );
  }

  @override
  Courses createAlias(String alias) {
    return Courses(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class Course extends DataClass implements Insertable<Course> {
  final String id;
  final String title;
  const Course({required this.id, required this.title});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    return map;
  }

  CoursesCompanion toCompanion(bool nullToAbsent) {
    return CoursesCompanion(id: Value(id), title: Value(title));
  }

  factory Course.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Course(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
    };
  }

  Course copyWith({String? id, String? title}) =>
      Course(id: id ?? this.id, title: title ?? this.title);
  Course copyWithCompanion(CoursesCompanion data) {
    return Course(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Course(')
          ..write('id: $id, ')
          ..write('title: $title')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Course && other.id == this.id && other.title == this.title);
}

class CoursesCompanion extends UpdateCompanion<Course> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> rowid;
  const CoursesCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CoursesCompanion.insert({
    required String id,
    required String title,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       title = Value(title);
  static Insertable<Course> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CoursesCompanion copyWith({
    Value<String>? id,
    Value<String>? title,
    Value<int>? rowid,
  }) {
    return CoursesCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CoursesCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class CourseLevels extends Table with TableInfo<CourseLevels, CourseLevel> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  CourseLevels(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0)',
  );
  static const VerificationMeta _courseIdMeta = const VerificationMeta(
    'courseId',
  );
  late final GeneratedColumn<String> courseId = GeneratedColumn<String>(
    'course_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES courses(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(title)) > 0)',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [id, courseId, title, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'course_levels';
  @override
  VerificationContext validateIntegrity(
    Insertable<CourseLevel> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('course_id')) {
      context.handle(
        _courseIdMeta,
        courseId.isAcceptableOrUnknown(data['course_id']!, _courseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_courseIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {courseId, position},
  ];
  @override
  CourseLevel map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CourseLevel(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      courseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}course_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  CourseLevels createAlias(String alias) {
    return CourseLevels(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (course_id, position)'];
  @override
  bool get dontWriteConstraints => true;
}

class CourseLevel extends DataClass implements Insertable<CourseLevel> {
  final String id;
  final String courseId;
  final String title;
  final int position;
  const CourseLevel({
    required this.id,
    required this.courseId,
    required this.title,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['course_id'] = Variable<String>(courseId);
    map['title'] = Variable<String>(title);
    map['position'] = Variable<int>(position);
    return map;
  }

  CourseLevelsCompanion toCompanion(bool nullToAbsent) {
    return CourseLevelsCompanion(
      id: Value(id),
      courseId: Value(courseId),
      title: Value(title),
      position: Value(position),
    );
  }

  factory CourseLevel.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CourseLevel(
      id: serializer.fromJson<String>(json['id']),
      courseId: serializer.fromJson<String>(json['course_id']),
      title: serializer.fromJson<String>(json['title']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'course_id': serializer.toJson<String>(courseId),
      'title': serializer.toJson<String>(title),
      'position': serializer.toJson<int>(position),
    };
  }

  CourseLevel copyWith({
    String? id,
    String? courseId,
    String? title,
    int? position,
  }) => CourseLevel(
    id: id ?? this.id,
    courseId: courseId ?? this.courseId,
    title: title ?? this.title,
    position: position ?? this.position,
  );
  CourseLevel copyWithCompanion(CourseLevelsCompanion data) {
    return CourseLevel(
      id: data.id.present ? data.id.value : this.id,
      courseId: data.courseId.present ? data.courseId.value : this.courseId,
      title: data.title.present ? data.title.value : this.title,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CourseLevel(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('title: $title, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, courseId, title, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CourseLevel &&
          other.id == this.id &&
          other.courseId == this.courseId &&
          other.title == this.title &&
          other.position == this.position);
}

class CourseLevelsCompanion extends UpdateCompanion<CourseLevel> {
  final Value<String> id;
  final Value<String> courseId;
  final Value<String> title;
  final Value<int> position;
  final Value<int> rowid;
  const CourseLevelsCompanion({
    this.id = const Value.absent(),
    this.courseId = const Value.absent(),
    this.title = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CourseLevelsCompanion.insert({
    required String id,
    required String courseId,
    required String title,
    required int position,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       courseId = Value(courseId),
       title = Value(title),
       position = Value(position);
  static Insertable<CourseLevel> custom({
    Expression<String>? id,
    Expression<String>? courseId,
    Expression<String>? title,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (courseId != null) 'course_id': courseId,
      if (title != null) 'title': title,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CourseLevelsCompanion copyWith({
    Value<String>? id,
    Value<String>? courseId,
    Value<String>? title,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return CourseLevelsCompanion(
      id: id ?? this.id,
      courseId: courseId ?? this.courseId,
      title: title ?? this.title,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (courseId.present) {
      map['course_id'] = Variable<String>(courseId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CourseLevelsCompanion(')
          ..write('id: $id, ')
          ..write('courseId: $courseId, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class Lessons extends Table with TableInfo<Lessons, Lesson> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  Lessons(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL PRIMARY KEY CHECK (length(trim(id)) > 0)',
  );
  static const VerificationMeta _levelIdMeta = const VerificationMeta(
    'levelId',
  );
  late final GeneratedColumn<String> levelId = GeneratedColumn<String>(
    'level_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL REFERENCES course_levels(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
    'title',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (length(trim(title)) > 0)',
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (position > 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [id, levelId, title, position];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lessons';
  @override
  VerificationContext validateIntegrity(
    Insertable<Lesson> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('level_id')) {
      context.handle(
        _levelIdMeta,
        levelId.isAcceptableOrUnknown(data['level_id']!, _levelIdMeta),
      );
    } else if (isInserting) {
      context.missing(_levelIdMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
        _titleMeta,
        title.isAcceptableOrUnknown(data['title']!, _titleMeta),
      );
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {levelId, position},
  ];
  @override
  Lesson map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return Lesson(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      levelId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}level_id'],
      )!,
      title: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}title'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
    );
  }

  @override
  Lessons createAlias(String alias) {
    return Lessons(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const ['UNIQUE (level_id, position)'];
  @override
  bool get dontWriteConstraints => true;
}

class Lesson extends DataClass implements Insertable<Lesson> {
  final String id;
  final String levelId;
  final String title;
  final int position;
  const Lesson({
    required this.id,
    required this.levelId,
    required this.title,
    required this.position,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['level_id'] = Variable<String>(levelId);
    map['title'] = Variable<String>(title);
    map['position'] = Variable<int>(position);
    return map;
  }

  LessonsCompanion toCompanion(bool nullToAbsent) {
    return LessonsCompanion(
      id: Value(id),
      levelId: Value(levelId),
      title: Value(title),
      position: Value(position),
    );
  }

  factory Lesson.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return Lesson(
      id: serializer.fromJson<String>(json['id']),
      levelId: serializer.fromJson<String>(json['level_id']),
      title: serializer.fromJson<String>(json['title']),
      position: serializer.fromJson<int>(json['position']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'level_id': serializer.toJson<String>(levelId),
      'title': serializer.toJson<String>(title),
      'position': serializer.toJson<int>(position),
    };
  }

  Lesson copyWith({
    String? id,
    String? levelId,
    String? title,
    int? position,
  }) => Lesson(
    id: id ?? this.id,
    levelId: levelId ?? this.levelId,
    title: title ?? this.title,
    position: position ?? this.position,
  );
  Lesson copyWithCompanion(LessonsCompanion data) {
    return Lesson(
      id: data.id.present ? data.id.value : this.id,
      levelId: data.levelId.present ? data.levelId.value : this.levelId,
      title: data.title.present ? data.title.value : this.title,
      position: data.position.present ? data.position.value : this.position,
    );
  }

  @override
  String toString() {
    return (StringBuffer('Lesson(')
          ..write('id: $id, ')
          ..write('levelId: $levelId, ')
          ..write('title: $title, ')
          ..write('position: $position')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, levelId, title, position);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is Lesson &&
          other.id == this.id &&
          other.levelId == this.levelId &&
          other.title == this.title &&
          other.position == this.position);
}

class LessonsCompanion extends UpdateCompanion<Lesson> {
  final Value<String> id;
  final Value<String> levelId;
  final Value<String> title;
  final Value<int> position;
  final Value<int> rowid;
  const LessonsCompanion({
    this.id = const Value.absent(),
    this.levelId = const Value.absent(),
    this.title = const Value.absent(),
    this.position = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonsCompanion.insert({
    required String id,
    required String levelId,
    required String title,
    required int position,
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       levelId = Value(levelId),
       title = Value(title),
       position = Value(position);
  static Insertable<Lesson> custom({
    Expression<String>? id,
    Expression<String>? levelId,
    Expression<String>? title,
    Expression<int>? position,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (levelId != null) 'level_id': levelId,
      if (title != null) 'title': title,
      if (position != null) 'position': position,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonsCompanion copyWith({
    Value<String>? id,
    Value<String>? levelId,
    Value<String>? title,
    Value<int>? position,
    Value<int>? rowid,
  }) {
    return LessonsCompanion(
      id: id ?? this.id,
      levelId: levelId ?? this.levelId,
      title: title ?? this.title,
      position: position ?? this.position,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (levelId.present) {
      map['level_id'] = Variable<String>(levelId.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonsCompanion(')
          ..write('id: $id, ')
          ..write('levelId: $levelId, ')
          ..write('title: $title, ')
          ..write('position: $position, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class LessonProgress extends Table
    with TableInfo<LessonProgress, LessonProgressData> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  LessonProgress(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints:
        'NOT NULL PRIMARY KEY REFERENCES lessons(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _completedAtUtcMsMeta = const VerificationMeta(
    'completedAtUtcMs',
  );
  late final GeneratedColumn<int> completedAtUtcMs = GeneratedColumn<int>(
    'completed_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (completed_at_utc_ms >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [lessonId, completedAtUtcMs];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'lesson_progress';
  @override
  VerificationContext validateIntegrity(
    Insertable<LessonProgressData> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('completed_at_utc_ms')) {
      context.handle(
        _completedAtUtcMsMeta,
        completedAtUtcMs.isAcceptableOrUnknown(
          data['completed_at_utc_ms']!,
          _completedAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_completedAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lessonId};
  @override
  LessonProgressData map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LessonProgressData(
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson_id'],
      )!,
      completedAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}completed_at_utc_ms'],
      )!,
    );
  }

  @override
  LessonProgress createAlias(String alias) {
    return LessonProgress(attachedDatabase, alias);
  }

  @override
  bool get dontWriteConstraints => true;
}

class LessonProgressData extends DataClass
    implements Insertable<LessonProgressData> {
  final String lessonId;
  final int completedAtUtcMs;
  const LessonProgressData({
    required this.lessonId,
    required this.completedAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lesson_id'] = Variable<String>(lessonId);
    map['completed_at_utc_ms'] = Variable<int>(completedAtUtcMs);
    return map;
  }

  LessonProgressCompanion toCompanion(bool nullToAbsent) {
    return LessonProgressCompanion(
      lessonId: Value(lessonId),
      completedAtUtcMs: Value(completedAtUtcMs),
    );
  }

  factory LessonProgressData.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LessonProgressData(
      lessonId: serializer.fromJson<String>(json['lesson_id']),
      completedAtUtcMs: serializer.fromJson<int>(json['completed_at_utc_ms']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lesson_id': serializer.toJson<String>(lessonId),
      'completed_at_utc_ms': serializer.toJson<int>(completedAtUtcMs),
    };
  }

  LessonProgressData copyWith({String? lessonId, int? completedAtUtcMs}) =>
      LessonProgressData(
        lessonId: lessonId ?? this.lessonId,
        completedAtUtcMs: completedAtUtcMs ?? this.completedAtUtcMs,
      );
  LessonProgressData copyWithCompanion(LessonProgressCompanion data) {
    return LessonProgressData(
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      completedAtUtcMs: data.completedAtUtcMs.present
          ? data.completedAtUtcMs.value
          : this.completedAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LessonProgressData(')
          ..write('lessonId: $lessonId, ')
          ..write('completedAtUtcMs: $completedAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lessonId, completedAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LessonProgressData &&
          other.lessonId == this.lessonId &&
          other.completedAtUtcMs == this.completedAtUtcMs);
}

class LessonProgressCompanion extends UpdateCompanion<LessonProgressData> {
  final Value<String> lessonId;
  final Value<int> completedAtUtcMs;
  final Value<int> rowid;
  const LessonProgressCompanion({
    this.lessonId = const Value.absent(),
    this.completedAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LessonProgressCompanion.insert({
    required String lessonId,
    required int completedAtUtcMs,
    this.rowid = const Value.absent(),
  }) : lessonId = Value(lessonId),
       completedAtUtcMs = Value(completedAtUtcMs);
  static Insertable<LessonProgressData> custom({
    Expression<String>? lessonId,
    Expression<int>? completedAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lessonId != null) 'lesson_id': lessonId,
      if (completedAtUtcMs != null) 'completed_at_utc_ms': completedAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LessonProgressCompanion copyWith({
    Value<String>? lessonId,
    Value<int>? completedAtUtcMs,
    Value<int>? rowid,
  }) {
    return LessonProgressCompanion(
      lessonId: lessonId ?? this.lessonId,
      completedAtUtcMs: completedAtUtcMs ?? this.completedAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (completedAtUtcMs.present) {
      map['completed_at_utc_ms'] = Variable<int>(completedAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LessonProgressCompanion(')
          ..write('lessonId: $lessonId, ')
          ..write('completedAtUtcMs: $completedAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class ReviewItems extends Table with TableInfo<ReviewItems, ReviewItem> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  ReviewItems(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _lessonIdMeta = const VerificationMeta(
    'lessonId',
  );
  late final GeneratedColumn<String> lessonId = GeneratedColumn<String>(
    'lesson_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL REFERENCES lessons(id) ON DELETE RESTRICT',
  );
  static const VerificationMeta _questionIndexMeta = const VerificationMeta(
    'questionIndex',
  );
  late final GeneratedColumn<int> questionIndex = GeneratedColumn<int>(
    'question_index',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (question_index >= 0)',
  );
  static const VerificationMeta _stageMeta = const VerificationMeta('stage');
  late final GeneratedColumn<int> stage = GeneratedColumn<int>(
    'stage',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (stage BETWEEN 0 AND 4)',
  );
  static const VerificationMeta _dueAtUtcMsMeta = const VerificationMeta(
    'dueAtUtcMs',
  );
  late final GeneratedColumn<int> dueAtUtcMs = GeneratedColumn<int>(
    'due_at_utc_ms',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
    $customConstraints: 'NOT NULL CHECK (due_at_utc_ms >= 0)',
  );
  @override
  List<GeneratedColumn> get $columns => [
    lessonId,
    questionIndex,
    stage,
    dueAtUtcMs,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'review_items';
  @override
  VerificationContext validateIntegrity(
    Insertable<ReviewItem> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('lesson_id')) {
      context.handle(
        _lessonIdMeta,
        lessonId.isAcceptableOrUnknown(data['lesson_id']!, _lessonIdMeta),
      );
    } else if (isInserting) {
      context.missing(_lessonIdMeta);
    }
    if (data.containsKey('question_index')) {
      context.handle(
        _questionIndexMeta,
        questionIndex.isAcceptableOrUnknown(
          data['question_index']!,
          _questionIndexMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_questionIndexMeta);
    }
    if (data.containsKey('stage')) {
      context.handle(
        _stageMeta,
        stage.isAcceptableOrUnknown(data['stage']!, _stageMeta),
      );
    } else if (isInserting) {
      context.missing(_stageMeta);
    }
    if (data.containsKey('due_at_utc_ms')) {
      context.handle(
        _dueAtUtcMsMeta,
        dueAtUtcMs.isAcceptableOrUnknown(
          data['due_at_utc_ms']!,
          _dueAtUtcMsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_dueAtUtcMsMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {lessonId, questionIndex};
  @override
  ReviewItem map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ReviewItem(
      lessonId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}lesson_id'],
      )!,
      questionIndex: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}question_index'],
      )!,
      stage: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}stage'],
      )!,
      dueAtUtcMs: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}due_at_utc_ms'],
      )!,
    );
  }

  @override
  ReviewItems createAlias(String alias) {
    return ReviewItems(attachedDatabase, alias);
  }

  @override
  List<String> get customConstraints => const [
    'PRIMARY KEY (lesson_id, question_index)',
  ];
  @override
  bool get dontWriteConstraints => true;
}

class ReviewItem extends DataClass implements Insertable<ReviewItem> {
  final String lessonId;
  final int questionIndex;
  final int stage;
  final int dueAtUtcMs;
  const ReviewItem({
    required this.lessonId,
    required this.questionIndex,
    required this.stage,
    required this.dueAtUtcMs,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['lesson_id'] = Variable<String>(lessonId);
    map['question_index'] = Variable<int>(questionIndex);
    map['stage'] = Variable<int>(stage);
    map['due_at_utc_ms'] = Variable<int>(dueAtUtcMs);
    return map;
  }

  ReviewItemsCompanion toCompanion(bool nullToAbsent) {
    return ReviewItemsCompanion(
      lessonId: Value(lessonId),
      questionIndex: Value(questionIndex),
      stage: Value(stage),
      dueAtUtcMs: Value(dueAtUtcMs),
    );
  }

  factory ReviewItem.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ReviewItem(
      lessonId: serializer.fromJson<String>(json['lesson_id']),
      questionIndex: serializer.fromJson<int>(json['question_index']),
      stage: serializer.fromJson<int>(json['stage']),
      dueAtUtcMs: serializer.fromJson<int>(json['due_at_utc_ms']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'lesson_id': serializer.toJson<String>(lessonId),
      'question_index': serializer.toJson<int>(questionIndex),
      'stage': serializer.toJson<int>(stage),
      'due_at_utc_ms': serializer.toJson<int>(dueAtUtcMs),
    };
  }

  ReviewItem copyWith({
    String? lessonId,
    int? questionIndex,
    int? stage,
    int? dueAtUtcMs,
  }) => ReviewItem(
    lessonId: lessonId ?? this.lessonId,
    questionIndex: questionIndex ?? this.questionIndex,
    stage: stage ?? this.stage,
    dueAtUtcMs: dueAtUtcMs ?? this.dueAtUtcMs,
  );
  ReviewItem copyWithCompanion(ReviewItemsCompanion data) {
    return ReviewItem(
      lessonId: data.lessonId.present ? data.lessonId.value : this.lessonId,
      questionIndex: data.questionIndex.present
          ? data.questionIndex.value
          : this.questionIndex,
      stage: data.stage.present ? data.stage.value : this.stage,
      dueAtUtcMs: data.dueAtUtcMs.present
          ? data.dueAtUtcMs.value
          : this.dueAtUtcMs,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ReviewItem(')
          ..write('lessonId: $lessonId, ')
          ..write('questionIndex: $questionIndex, ')
          ..write('stage: $stage, ')
          ..write('dueAtUtcMs: $dueAtUtcMs')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(lessonId, questionIndex, stage, dueAtUtcMs);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ReviewItem &&
          other.lessonId == this.lessonId &&
          other.questionIndex == this.questionIndex &&
          other.stage == this.stage &&
          other.dueAtUtcMs == this.dueAtUtcMs);
}

class ReviewItemsCompanion extends UpdateCompanion<ReviewItem> {
  final Value<String> lessonId;
  final Value<int> questionIndex;
  final Value<int> stage;
  final Value<int> dueAtUtcMs;
  final Value<int> rowid;
  const ReviewItemsCompanion({
    this.lessonId = const Value.absent(),
    this.questionIndex = const Value.absent(),
    this.stage = const Value.absent(),
    this.dueAtUtcMs = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ReviewItemsCompanion.insert({
    required String lessonId,
    required int questionIndex,
    required int stage,
    required int dueAtUtcMs,
    this.rowid = const Value.absent(),
  }) : lessonId = Value(lessonId),
       questionIndex = Value(questionIndex),
       stage = Value(stage),
       dueAtUtcMs = Value(dueAtUtcMs);
  static Insertable<ReviewItem> custom({
    Expression<String>? lessonId,
    Expression<int>? questionIndex,
    Expression<int>? stage,
    Expression<int>? dueAtUtcMs,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (lessonId != null) 'lesson_id': lessonId,
      if (questionIndex != null) 'question_index': questionIndex,
      if (stage != null) 'stage': stage,
      if (dueAtUtcMs != null) 'due_at_utc_ms': dueAtUtcMs,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ReviewItemsCompanion copyWith({
    Value<String>? lessonId,
    Value<int>? questionIndex,
    Value<int>? stage,
    Value<int>? dueAtUtcMs,
    Value<int>? rowid,
  }) {
    return ReviewItemsCompanion(
      lessonId: lessonId ?? this.lessonId,
      questionIndex: questionIndex ?? this.questionIndex,
      stage: stage ?? this.stage,
      dueAtUtcMs: dueAtUtcMs ?? this.dueAtUtcMs,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (lessonId.present) {
      map['lesson_id'] = Variable<String>(lessonId.value);
    }
    if (questionIndex.present) {
      map['question_index'] = Variable<int>(questionIndex.value);
    }
    if (stage.present) {
      map['stage'] = Variable<int>(stage.value);
    }
    if (dueAtUtcMs.present) {
      map['due_at_utc_ms'] = Variable<int>(dueAtUtcMs.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('ReviewItemsCompanion(')
          ..write('lessonId: $lessonId, ')
          ..write('questionIndex: $questionIndex, ')
          ..write('stage: $stage, ')
          ..write('dueAtUtcMs: $dueAtUtcMs, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$CatalogDatabase extends GeneratedDatabase {
  _$CatalogDatabase(QueryExecutor e) : super(e);
  $CatalogDatabaseManager get managers => $CatalogDatabaseManager(this);
  late final Courses courses = Courses(this);
  late final CourseLevels courseLevels = CourseLevels(this);
  late final Lessons lessons = Lessons(this);
  late final LessonProgress lessonProgress = LessonProgress(this);
  late final ReviewItems reviewItems = ReviewItems(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    courses,
    courseLevels,
    lessons,
    lessonProgress,
    reviewItems,
  ];
}

typedef $CoursesCreateCompanionBuilder = CoursesCompanion Function({
  required String id,
  required String title,
  Value<int> rowid,
});
typedef $CoursesUpdateCompanionBuilder = CoursesCompanion Function({
  Value<String> id,
  Value<String> title,
  Value<int> rowid,
});

final class $CoursesReferences
    extends BaseReferences<_$CatalogDatabase, Courses, Course> {
  $CoursesReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<CourseLevels, List<CourseLevel>>
  _courseLevelsRefsTable(_$CatalogDatabase db) => MultiTypedResultKey.fromTable(
    db.courseLevels,
    aliasName: 'courses__id__course_levels__course_id',
  );

  $CourseLevelsProcessedTableManager get courseLevelsRefs {
    final manager = $CourseLevelsTableManager(
      $_db,
      $_db.courseLevels,
    ).filter((f) => f.courseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_courseLevelsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $CoursesFilterComposer extends Composer<_$CatalogDatabase, Courses> {
  $CoursesFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> courseLevelsRefs(
    Expression<bool> Function($CourseLevelsFilterComposer f) f,
  ) {
    final $CourseLevelsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseLevels,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CourseLevelsFilterComposer(
            $db: $db,
            $table: $db.courseLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CoursesOrderingComposer extends Composer<_$CatalogDatabase, Courses> {
  $CoursesOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );
}

class $CoursesAnnotationComposer extends Composer<_$CatalogDatabase, Courses> {
  $CoursesAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  Expression<T> courseLevelsRefs<T extends Object>(
    Expression<T> Function($CourseLevelsAnnotationComposer a) f,
  ) {
    final $CourseLevelsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.courseLevels,
      getReferencedColumn: (t) => t.courseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CourseLevelsAnnotationComposer(
            $db: $db,
            $table: $db.courseLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CoursesTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          Courses,
          Course,
          $CoursesFilterComposer,
          $CoursesOrderingComposer,
          $CoursesAnnotationComposer,
          $CoursesCreateCompanionBuilder,
          $CoursesUpdateCompanionBuilder,
          (Course, $CoursesReferences),
          Course,
          PrefetchHooks Function({bool courseLevelsRefs})
        > {
  $CoursesTableManager(_$CatalogDatabase db, Courses table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CoursesFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CoursesOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CoursesAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) => CoursesCompanion(id: id, title: title, rowid: rowid),
          createCompanionCallback: ({
            required String id,
            required String title,
            Value<int> rowid = const Value.absent(),
          }) => CoursesCompanion.insert(id: id, title: title, rowid: rowid),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Courses, Course>(table),
                  $CoursesReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseLevelsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (courseLevelsRefs) db.courseLevels],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (courseLevelsRefs)
                    await $_getPrefetchedDataByColumns<
                      Course,
                      Courses,
                      CourseLevel,
                      CourseLevels
                    >(
                      currentTable: table,
                      referencedTable: $CoursesReferences
                          ._courseLevelsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $CoursesReferences(db, table, p0).courseLevelsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'course_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $CoursesProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      Courses,
      Course,
      $CoursesFilterComposer,
      $CoursesOrderingComposer,
      $CoursesAnnotationComposer,
      $CoursesCreateCompanionBuilder,
      $CoursesUpdateCompanionBuilder,
      (Course, $CoursesReferences),
      Course,
      PrefetchHooks Function({bool courseLevelsRefs})
    >;
typedef $CourseLevelsCreateCompanionBuilder = CourseLevelsCompanion Function({
  required String id,
  required String courseId,
  required String title,
  required int position,
  Value<int> rowid,
});
typedef $CourseLevelsUpdateCompanionBuilder = CourseLevelsCompanion Function({
  Value<String> id,
  Value<String> courseId,
  Value<String> title,
  Value<int> position,
  Value<int> rowid,
});

final class $CourseLevelsReferences
    extends BaseReferences<_$CatalogDatabase, CourseLevels, CourseLevel> {
  $CourseLevelsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Courses _courseIdTable(_$CatalogDatabase db) =>
      db.courses.createAlias('course_levels__course_id__courses__id');

  $CoursesProcessedTableManager get courseId {
    final $_column = $_itemColumn<String>('course_id')!;

    final manager = $CoursesTableManager(
      $_db,
      $_db.courses,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_courseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<Lessons, List<Lesson>> _lessonsRefsTable(
    _$CatalogDatabase db,
  ) => MultiTypedResultKey.fromTable(
    db.lessons,
    aliasName: 'course_levels__id__lessons__level_id',
  );

  $LessonsProcessedTableManager get lessonsRefs {
    final manager = $LessonsTableManager(
      $_db,
      $_db.lessons,
    ).filter((f) => f.levelId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $CourseLevelsFilterComposer
    extends Composer<_$CatalogDatabase, CourseLevels> {
  $CourseLevelsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $CoursesFilterComposer get courseId {
    final $CoursesFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CoursesFilterComposer(
            $db: $db,
            $table: $db.courses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> lessonsRefs(
    Expression<bool> Function($LessonsFilterComposer f) f,
  ) {
    final $LessonsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.levelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsFilterComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CourseLevelsOrderingComposer
    extends Composer<_$CatalogDatabase, CourseLevels> {
  $CourseLevelsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $CoursesOrderingComposer get courseId {
    final $CoursesOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CoursesOrderingComposer(
            $db: $db,
            $table: $db.courses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $CourseLevelsAnnotationComposer
    extends Composer<_$CatalogDatabase, CourseLevels> {
  $CourseLevelsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $CoursesAnnotationComposer get courseId {
    final $CoursesAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.courseId,
      referencedTable: $db.courses,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CoursesAnnotationComposer(
            $db: $db,
            $table: $db.courses,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> lessonsRefs<T extends Object>(
    Expression<T> Function($LessonsAnnotationComposer a) f,
  ) {
    final $LessonsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.levelId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsAnnotationComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $CourseLevelsTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          CourseLevels,
          CourseLevel,
          $CourseLevelsFilterComposer,
          $CourseLevelsOrderingComposer,
          $CourseLevelsAnnotationComposer,
          $CourseLevelsCreateCompanionBuilder,
          $CourseLevelsUpdateCompanionBuilder,
          (CourseLevel, $CourseLevelsReferences),
          CourseLevel,
          PrefetchHooks Function({bool courseId, bool lessonsRefs})
        > {
  $CourseLevelsTableManager(_$CatalogDatabase db, CourseLevels table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $CourseLevelsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $CourseLevelsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $CourseLevelsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> courseId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CourseLevelsCompanion(
                id: id,
                courseId: courseId,
                title: title,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String courseId,
                required String title,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => CourseLevelsCompanion.insert(
                id: id,
                courseId: courseId,
                title: title,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<CourseLevels, CourseLevel>(table),
                  $CourseLevelsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({courseId = false, lessonsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (lessonsRefs) db.lessons],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (courseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.courseId,
                        referencedTable: $CourseLevelsReferences._courseIdTable(
                          db,
                        ),
                        referencedColumn: $CourseLevelsReferences
                            ._courseIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [
                  if (lessonsRefs)
                    await $_getPrefetchedDataByColumns<
                      CourseLevel,
                      CourseLevels,
                      Lesson,
                      Lessons
                    >(
                      currentTable: table,
                      referencedTable: $CourseLevelsReferences
                          ._lessonsRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $CourseLevelsReferences(db, table, p0).lessonsRefs,
                      currentColumn: 'id',
                      referencedColumn: 'level_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $CourseLevelsProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      CourseLevels,
      CourseLevel,
      $CourseLevelsFilterComposer,
      $CourseLevelsOrderingComposer,
      $CourseLevelsAnnotationComposer,
      $CourseLevelsCreateCompanionBuilder,
      $CourseLevelsUpdateCompanionBuilder,
      (CourseLevel, $CourseLevelsReferences),
      CourseLevel,
      PrefetchHooks Function({bool courseId, bool lessonsRefs})
    >;
typedef $LessonsCreateCompanionBuilder = LessonsCompanion Function({
  required String id,
  required String levelId,
  required String title,
  required int position,
  Value<int> rowid,
});
typedef $LessonsUpdateCompanionBuilder = LessonsCompanion Function({
  Value<String> id,
  Value<String> levelId,
  Value<String> title,
  Value<int> position,
  Value<int> rowid,
});

final class $LessonsReferences
    extends BaseReferences<_$CatalogDatabase, Lessons, Lesson> {
  $LessonsReferences(super.$_db, super.$_table, super.$_typedResult);

  static CourseLevels _levelIdTable(_$CatalogDatabase db) =>
      db.courseLevels.createAlias('lessons__level_id__course_levels__id');

  $CourseLevelsProcessedTableManager get levelId {
    final $_column = $_itemColumn<String>('level_id')!;

    final manager = $CourseLevelsTableManager(
      $_db,
      $_db.courseLevels,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_levelIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<LessonProgress, List<LessonProgressData>>
  _lessonProgressRefsTable(_$CatalogDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.lessonProgress,
        aliasName: 'lessons__id__lesson_progress__lesson_id',
      );

  $LessonProgressProcessedTableManager get lessonProgressRefs {
    final manager = $LessonProgressTableManager(
      $_db,
      $_db.lessonProgress,
    ).filter((f) => f.lessonId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_lessonProgressRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<ReviewItems, List<ReviewItem>>
  _reviewItemsRefsTable(_$CatalogDatabase db) => MultiTypedResultKey.fromTable(
    db.reviewItems,
    aliasName: 'lessons__id__review_items__lesson_id',
  );

  $ReviewItemsProcessedTableManager get reviewItemsRefs {
    final manager = $ReviewItemsTableManager(
      $_db,
      $_db.reviewItems,
    ).filter((f) => f.lessonId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_reviewItemsRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $LessonsFilterComposer extends Composer<_$CatalogDatabase, Lessons> {
  $LessonsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  $CourseLevelsFilterComposer get levelId {
    final $CourseLevelsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.levelId,
      referencedTable: $db.courseLevels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CourseLevelsFilterComposer(
            $db: $db,
            $table: $db.courseLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> lessonProgressRefs(
    Expression<bool> Function($LessonProgressFilterComposer f) f,
  ) {
    final $LessonProgressFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonProgress,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonProgressFilterComposer(
            $db: $db,
            $table: $db.lessonProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> reviewItemsRefs(
    Expression<bool> Function($ReviewItemsFilterComposer f) f,
  ) {
    final $ReviewItemsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewItems,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ReviewItemsFilterComposer(
            $db: $db,
            $table: $db.reviewItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $LessonsOrderingComposer extends Composer<_$CatalogDatabase, Lessons> {
  $LessonsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get title => $composableBuilder(
    column: $table.title,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  $CourseLevelsOrderingComposer get levelId {
    final $CourseLevelsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.levelId,
      referencedTable: $db.courseLevels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CourseLevelsOrderingComposer(
            $db: $db,
            $table: $db.courseLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LessonsAnnotationComposer extends Composer<_$CatalogDatabase, Lessons> {
  $LessonsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  $CourseLevelsAnnotationComposer get levelId {
    final $CourseLevelsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.levelId,
      referencedTable: $db.courseLevels,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $CourseLevelsAnnotationComposer(
            $db: $db,
            $table: $db.courseLevels,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> lessonProgressRefs<T extends Object>(
    Expression<T> Function($LessonProgressAnnotationComposer a) f,
  ) {
    final $LessonProgressAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.lessonProgress,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonProgressAnnotationComposer(
            $db: $db,
            $table: $db.lessonProgress,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> reviewItemsRefs<T extends Object>(
    Expression<T> Function($ReviewItemsAnnotationComposer a) f,
  ) {
    final $ReviewItemsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.reviewItems,
      getReferencedColumn: (t) => t.lessonId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $ReviewItemsAnnotationComposer(
            $db: $db,
            $table: $db.reviewItems,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $LessonsTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          Lessons,
          Lesson,
          $LessonsFilterComposer,
          $LessonsOrderingComposer,
          $LessonsAnnotationComposer,
          $LessonsCreateCompanionBuilder,
          $LessonsUpdateCompanionBuilder,
          (Lesson, $LessonsReferences),
          Lesson,
          PrefetchHooks Function({
            bool levelId,
            bool lessonProgressRefs,
            bool reviewItemsRefs,
          })
        > {
  $LessonsTableManager(_$CatalogDatabase db, Lessons table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LessonsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LessonsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LessonsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> levelId = const Value.absent(),
                Value<String> title = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonsCompanion(
                id: id,
                levelId: levelId,
                title: title,
                position: position,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String levelId,
                required String title,
                required int position,
                Value<int> rowid = const Value.absent(),
              }) => LessonsCompanion.insert(
                id: id,
                levelId: levelId,
                title: title,
                position: position,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<Lessons, Lesson>(table),
                  $LessonsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                levelId = false,
                lessonProgressRefs = false,
                reviewItemsRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (lessonProgressRefs) db.lessonProgress,
                    if (reviewItemsRefs) db.reviewItems,
                  ],
                  addJoins:
                      <
                        T extends TableManagerState<
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic,
                          dynamic
                        >
                      >(state) {
                        if (levelId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.levelId,
                            referencedTable: $LessonsReferences._levelIdTable(
                              db,
                            ),
                            referencedColumn: $LessonsReferences
                                ._levelIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (lessonProgressRefs)
                        await $_getPrefetchedDataByColumns<
                          Lesson,
                          Lessons,
                          LessonProgressData,
                          LessonProgress
                        >(
                          currentTable: table,
                          referencedTable: $LessonsReferences
                              ._lessonProgressRefsTable(db),
                          managerFromTypedResult: (p0) => $LessonsReferences(
                            db,
                            table,
                            p0,
                          ).lessonProgressRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lesson_id',
                          typedResults: items,
                        ),
                      if (reviewItemsRefs)
                        await $_getPrefetchedDataByColumns<
                          Lesson,
                          Lessons,
                          ReviewItem,
                          ReviewItems
                        >(
                          currentTable: table,
                          referencedTable: $LessonsReferences
                              ._reviewItemsRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $LessonsReferences(db, table, p0).reviewItemsRefs,
                          currentColumn: 'id',
                          referencedColumn: 'lesson_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $LessonsProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      Lessons,
      Lesson,
      $LessonsFilterComposer,
      $LessonsOrderingComposer,
      $LessonsAnnotationComposer,
      $LessonsCreateCompanionBuilder,
      $LessonsUpdateCompanionBuilder,
      (Lesson, $LessonsReferences),
      Lesson,
      PrefetchHooks Function({
        bool levelId,
        bool lessonProgressRefs,
        bool reviewItemsRefs,
      })
    >;
typedef $LessonProgressCreateCompanionBuilder =
    LessonProgressCompanion Function({
      required String lessonId,
      required int completedAtUtcMs,
      Value<int> rowid,
    });
typedef $LessonProgressUpdateCompanionBuilder =
    LessonProgressCompanion Function({
      Value<String> lessonId,
      Value<int> completedAtUtcMs,
      Value<int> rowid,
    });

final class $LessonProgressReferences
    extends
        BaseReferences<_$CatalogDatabase, LessonProgress, LessonProgressData> {
  $LessonProgressReferences(super.$_db, super.$_table, super.$_typedResult);

  static Lessons _lessonIdTable(_$CatalogDatabase db) =>
      db.lessons.createAlias('lesson_progress__lesson_id__lessons__id');

  $LessonsProcessedTableManager get lessonId {
    final $_column = $_itemColumn<String>('lesson_id')!;

    final manager = $LessonsTableManager(
      $_db,
      $_db.lessons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $LessonProgressFilterComposer
    extends Composer<_$CatalogDatabase, LessonProgress> {
  $LessonProgressFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get completedAtUtcMs => $composableBuilder(
    column: $table.completedAtUtcMs,
    builder: (column) => ColumnFilters(column),
  );

  $LessonsFilterComposer get lessonId {
    final $LessonsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsFilterComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LessonProgressOrderingComposer
    extends Composer<_$CatalogDatabase, LessonProgress> {
  $LessonProgressOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get completedAtUtcMs => $composableBuilder(
    column: $table.completedAtUtcMs,
    builder: (column) => ColumnOrderings(column),
  );

  $LessonsOrderingComposer get lessonId {
    final $LessonsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsOrderingComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LessonProgressAnnotationComposer
    extends Composer<_$CatalogDatabase, LessonProgress> {
  $LessonProgressAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get completedAtUtcMs => $composableBuilder(
    column: $table.completedAtUtcMs,
    builder: (column) => column,
  );

  $LessonsAnnotationComposer get lessonId {
    final $LessonsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsAnnotationComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $LessonProgressTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          LessonProgress,
          LessonProgressData,
          $LessonProgressFilterComposer,
          $LessonProgressOrderingComposer,
          $LessonProgressAnnotationComposer,
          $LessonProgressCreateCompanionBuilder,
          $LessonProgressUpdateCompanionBuilder,
          (LessonProgressData, $LessonProgressReferences),
          LessonProgressData,
          PrefetchHooks Function({bool lessonId})
        > {
  $LessonProgressTableManager(_$CatalogDatabase db, LessonProgress table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $LessonProgressFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $LessonProgressOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $LessonProgressAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> lessonId = const Value.absent(),
                Value<int> completedAtUtcMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => LessonProgressCompanion(
                lessonId: lessonId,
                completedAtUtcMs: completedAtUtcMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String lessonId,
                required int completedAtUtcMs,
                Value<int> rowid = const Value.absent(),
              }) => LessonProgressCompanion.insert(
                lessonId: lessonId,
                completedAtUtcMs: completedAtUtcMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<LessonProgress, LessonProgressData>(table),
                  $LessonProgressReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lessonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lessonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.lessonId,
                        referencedTable: $LessonProgressReferences
                            ._lessonIdTable(db),
                        referencedColumn: $LessonProgressReferences
                            ._lessonIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $LessonProgressProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      LessonProgress,
      LessonProgressData,
      $LessonProgressFilterComposer,
      $LessonProgressOrderingComposer,
      $LessonProgressAnnotationComposer,
      $LessonProgressCreateCompanionBuilder,
      $LessonProgressUpdateCompanionBuilder,
      (LessonProgressData, $LessonProgressReferences),
      LessonProgressData,
      PrefetchHooks Function({bool lessonId})
    >;
typedef $ReviewItemsCreateCompanionBuilder = ReviewItemsCompanion Function({
  required String lessonId,
  required int questionIndex,
  required int stage,
  required int dueAtUtcMs,
  Value<int> rowid,
});
typedef $ReviewItemsUpdateCompanionBuilder = ReviewItemsCompanion Function({
  Value<String> lessonId,
  Value<int> questionIndex,
  Value<int> stage,
  Value<int> dueAtUtcMs,
  Value<int> rowid,
});

final class $ReviewItemsReferences
    extends BaseReferences<_$CatalogDatabase, ReviewItems, ReviewItem> {
  $ReviewItemsReferences(super.$_db, super.$_table, super.$_typedResult);

  static Lessons _lessonIdTable(_$CatalogDatabase db) =>
      db.lessons.createAlias('review_items__lesson_id__lessons__id');

  $LessonsProcessedTableManager get lessonId {
    final $_column = $_itemColumn<String>('lesson_id')!;

    final manager = $LessonsTableManager(
      $_db,
      $_db.lessons,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_lessonIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $ReviewItemsFilterComposer
    extends Composer<_$CatalogDatabase, ReviewItems> {
  $ReviewItemsFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get questionIndex => $composableBuilder(
    column: $table.questionIndex,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get dueAtUtcMs => $composableBuilder(
    column: $table.dueAtUtcMs,
    builder: (column) => ColumnFilters(column),
  );

  $LessonsFilterComposer get lessonId {
    final $LessonsFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsFilterComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ReviewItemsOrderingComposer
    extends Composer<_$CatalogDatabase, ReviewItems> {
  $ReviewItemsOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get questionIndex => $composableBuilder(
    column: $table.questionIndex,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get stage => $composableBuilder(
    column: $table.stage,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get dueAtUtcMs => $composableBuilder(
    column: $table.dueAtUtcMs,
    builder: (column) => ColumnOrderings(column),
  );

  $LessonsOrderingComposer get lessonId {
    final $LessonsOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsOrderingComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ReviewItemsAnnotationComposer
    extends Composer<_$CatalogDatabase, ReviewItems> {
  $ReviewItemsAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get questionIndex => $composableBuilder(
    column: $table.questionIndex,
    builder: (column) => column,
  );

  GeneratedColumn<int> get stage =>
      $composableBuilder(column: $table.stage, builder: (column) => column);

  GeneratedColumn<int> get dueAtUtcMs => $composableBuilder(
    column: $table.dueAtUtcMs,
    builder: (column) => column,
  );

  $LessonsAnnotationComposer get lessonId {
    final $LessonsAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.lessonId,
      referencedTable: $db.lessons,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $LessonsAnnotationComposer(
            $db: $db,
            $table: $db.lessons,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $ReviewItemsTableManager
    extends
        RootTableManager<
          _$CatalogDatabase,
          ReviewItems,
          ReviewItem,
          $ReviewItemsFilterComposer,
          $ReviewItemsOrderingComposer,
          $ReviewItemsAnnotationComposer,
          $ReviewItemsCreateCompanionBuilder,
          $ReviewItemsUpdateCompanionBuilder,
          (ReviewItem, $ReviewItemsReferences),
          ReviewItem,
          PrefetchHooks Function({bool lessonId})
        > {
  $ReviewItemsTableManager(_$CatalogDatabase db, ReviewItems table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $ReviewItemsFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $ReviewItemsOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $ReviewItemsAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> lessonId = const Value.absent(),
                Value<int> questionIndex = const Value.absent(),
                Value<int> stage = const Value.absent(),
                Value<int> dueAtUtcMs = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ReviewItemsCompanion(
                lessonId: lessonId,
                questionIndex: questionIndex,
                stage: stage,
                dueAtUtcMs: dueAtUtcMs,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String lessonId,
                required int questionIndex,
                required int stage,
                required int dueAtUtcMs,
                Value<int> rowid = const Value.absent(),
              }) => ReviewItemsCompanion.insert(
                lessonId: lessonId,
                questionIndex: questionIndex,
                stage: stage,
                dueAtUtcMs: dueAtUtcMs,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<ReviewItems, ReviewItem>(table),
                  $ReviewItemsReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({lessonId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins:
                  <
                    T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic
                    >
                  >(state) {
                    if (lessonId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.lessonId,
                        referencedTable: $ReviewItemsReferences._lessonIdTable(
                          db,
                        ),
                        referencedColumn: $ReviewItemsReferences
                            ._lessonIdTable(db)
                            .id,
                      ) as T;
                    }

                    return state;
                  },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ),
      );
}

typedef $ReviewItemsProcessedTableManager =
    ProcessedTableManager<
      _$CatalogDatabase,
      ReviewItems,
      ReviewItem,
      $ReviewItemsFilterComposer,
      $ReviewItemsOrderingComposer,
      $ReviewItemsAnnotationComposer,
      $ReviewItemsCreateCompanionBuilder,
      $ReviewItemsUpdateCompanionBuilder,
      (ReviewItem, $ReviewItemsReferences),
      ReviewItem,
      PrefetchHooks Function({bool lessonId})
    >;

class $CatalogDatabaseManager {
  final _$CatalogDatabase _db;
  $CatalogDatabaseManager(this._db);
  $CoursesTableManager get courses => $CoursesTableManager(_db, _db.courses);
  $CourseLevelsTableManager get courseLevels =>
      $CourseLevelsTableManager(_db, _db.courseLevels);
  $LessonsTableManager get lessons => $LessonsTableManager(_db, _db.lessons);
  $LessonProgressTableManager get lessonProgress =>
      $LessonProgressTableManager(_db, _db.lessonProgress);
  $ReviewItemsTableManager get reviewItems =>
      $ReviewItemsTableManager(_db, _db.reviewItems);
}
