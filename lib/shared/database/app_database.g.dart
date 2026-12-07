// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_database.dart';

// ignore_for_file: type=lint
class $UserProfilesTable extends UserProfiles
    with TableInfo<$UserProfilesTable, UserProfileRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $UserProfilesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _firstNameMeta = const VerificationMeta(
    'firstName',
  );
  @override
  late final GeneratedColumn<String> firstName = GeneratedColumn<String>(
    'first_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lastNameMeta = const VerificationMeta(
    'lastName',
  );
  @override
  late final GeneratedColumn<String> lastName = GeneratedColumn<String>(
    'last_name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [id, firstName, lastName, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'user_profiles';
  @override
  VerificationContext validateIntegrity(
    Insertable<UserProfileRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('first_name')) {
      context.handle(
        _firstNameMeta,
        firstName.isAcceptableOrUnknown(data['first_name']!, _firstNameMeta),
      );
    } else if (isInserting) {
      context.missing(_firstNameMeta);
    }
    if (data.containsKey('last_name')) {
      context.handle(
        _lastNameMeta,
        lastName.isAcceptableOrUnknown(data['last_name']!, _lastNameMeta),
      );
    } else if (isInserting) {
      context.missing(_lastNameMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  UserProfileRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return UserProfileRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      firstName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}first_name'],
      )!,
      lastName: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}last_name'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $UserProfilesTable createAlias(String alias) {
    return $UserProfilesTable(attachedDatabase, alias);
  }
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  /// Always 1: the app has one user.
  final int id;
  final String firstName;
  final String lastName;
  final DateTime updatedAt;
  const UserProfileRow({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      firstName: Value(firstName),
      lastName: Value(lastName),
      updatedAt: Value(updatedAt),
    );
  }

  factory UserProfileRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return UserProfileRow(
      id: serializer.fromJson<int>(json['id']),
      firstName: serializer.fromJson<String>(json['firstName']),
      lastName: serializer.fromJson<String>(json['lastName']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'firstName': serializer.toJson<String>(firstName),
      'lastName': serializer.toJson<String>(lastName),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfileRow copyWith({
    int? id,
    String? firstName,
    String? lastName,
    DateTime? updatedAt,
  }) => UserProfileRow(
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfileRow copyWithCompanion(UserProfilesCompanion data) {
    return UserProfileRow(
      id: data.id.present ? data.id.value : this.id,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, firstName, lastName, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.id == this.id &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<int> id;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<DateTime> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String firstName,
    required String lastName,
    this.updatedAt = const Value.absent(),
  }) : firstName = Value(firstName),
       lastName = Value(lastName);
  static Insertable<UserProfileRow> custom({
    Expression<int>? id,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? firstName,
    Value<String>? lastName,
    Value<DateTime>? updatedAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (firstName.present) {
      map['first_name'] = Variable<String>(firstName.value);
    }
    if (lastName.present) {
      map['last_name'] = Variable<String>(lastName.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('UserProfilesCompanion(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SleepSettingsTable extends SleepSettings
    with TableInfo<$SleepSettingsTable, SleepSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SleepSettingsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(1),
  );
  static const VerificationMeta _goalMinutesMeta = const VerificationMeta(
    'goalMinutes',
  );
  @override
  late final GeneratedColumn<int> goalMinutes = GeneratedColumn<int>(
    'goal_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fallAsleepMinutesMeta = const VerificationMeta(
    'fallAsleepMinutes',
  );
  @override
  late final GeneratedColumn<int> fallAsleepMinutes = GeneratedColumn<int>(
    'fall_asleep_minutes',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    goalMinutes,
    fallAsleepMinutes,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sleep_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<SleepSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('goal_minutes')) {
      context.handle(
        _goalMinutesMeta,
        goalMinutes.isAcceptableOrUnknown(
          data['goal_minutes']!,
          _goalMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_goalMinutesMeta);
    }
    if (data.containsKey('fall_asleep_minutes')) {
      context.handle(
        _fallAsleepMinutesMeta,
        fallAsleepMinutes.isAcceptableOrUnknown(
          data['fall_asleep_minutes']!,
          _fallAsleepMinutesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_fallAsleepMinutesMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SleepSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SleepSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      goalMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}goal_minutes'],
      )!,
      fallAsleepMinutes: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fall_asleep_minutes'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SleepSettingsTable createAlias(String alias) {
    return $SleepSettingsTable(attachedDatabase, alias);
  }
}

class SleepSettingsRow extends DataClass
    implements Insertable<SleepSettingsRow> {
  /// Always 1: the app has one set of sleep settings.
  final int id;

  /// How long the user wants to sleep.
  final int goalMinutes;

  /// How long falling asleep usually takes.
  final int fallAsleepMinutes;
  final DateTime updatedAt;
  const SleepSettingsRow({
    required this.id,
    required this.goalMinutes,
    required this.fallAsleepMinutes,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['goal_minutes'] = Variable<int>(goalMinutes);
    map['fall_asleep_minutes'] = Variable<int>(fallAsleepMinutes);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SleepSettingsCompanion toCompanion(bool nullToAbsent) {
    return SleepSettingsCompanion(
      id: Value(id),
      goalMinutes: Value(goalMinutes),
      fallAsleepMinutes: Value(fallAsleepMinutes),
      updatedAt: Value(updatedAt),
    );
  }

  factory SleepSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SleepSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      goalMinutes: serializer.fromJson<int>(json['goalMinutes']),
      fallAsleepMinutes: serializer.fromJson<int>(json['fallAsleepMinutes']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'goalMinutes': serializer.toJson<int>(goalMinutes),
      'fallAsleepMinutes': serializer.toJson<int>(fallAsleepMinutes),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SleepSettingsRow copyWith({
    int? id,
    int? goalMinutes,
    int? fallAsleepMinutes,
    DateTime? updatedAt,
  }) => SleepSettingsRow(
    id: id ?? this.id,
    goalMinutes: goalMinutes ?? this.goalMinutes,
    fallAsleepMinutes: fallAsleepMinutes ?? this.fallAsleepMinutes,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SleepSettingsRow copyWithCompanion(SleepSettingsCompanion data) {
    return SleepSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      goalMinutes: data.goalMinutes.present
          ? data.goalMinutes.value
          : this.goalMinutes,
      fallAsleepMinutes: data.fallAsleepMinutes.present
          ? data.fallAsleepMinutes.value
          : this.fallAsleepMinutes,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SleepSettingsRow(')
          ..write('id: $id, ')
          ..write('goalMinutes: $goalMinutes, ')
          ..write('fallAsleepMinutes: $fallAsleepMinutes, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, goalMinutes, fallAsleepMinutes, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SleepSettingsRow &&
          other.id == this.id &&
          other.goalMinutes == this.goalMinutes &&
          other.fallAsleepMinutes == this.fallAsleepMinutes &&
          other.updatedAt == this.updatedAt);
}

class SleepSettingsCompanion extends UpdateCompanion<SleepSettingsRow> {
  final Value<int> id;
  final Value<int> goalMinutes;
  final Value<int> fallAsleepMinutes;
  final Value<DateTime> updatedAt;
  const SleepSettingsCompanion({
    this.id = const Value.absent(),
    this.goalMinutes = const Value.absent(),
    this.fallAsleepMinutes = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  SleepSettingsCompanion.insert({
    this.id = const Value.absent(),
    required int goalMinutes,
    required int fallAsleepMinutes,
    this.updatedAt = const Value.absent(),
  }) : goalMinutes = Value(goalMinutes),
       fallAsleepMinutes = Value(fallAsleepMinutes);
  static Insertable<SleepSettingsRow> custom({
    Expression<int>? id,
    Expression<int>? goalMinutes,
    Expression<int>? fallAsleepMinutes,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (goalMinutes != null) 'goal_minutes': goalMinutes,
      if (fallAsleepMinutes != null) 'fall_asleep_minutes': fallAsleepMinutes,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  SleepSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? goalMinutes,
    Value<int>? fallAsleepMinutes,
    Value<DateTime>? updatedAt,
  }) {
    return SleepSettingsCompanion(
      id: id ?? this.id,
      goalMinutes: goalMinutes ?? this.goalMinutes,
      fallAsleepMinutes: fallAsleepMinutes ?? this.fallAsleepMinutes,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (goalMinutes.present) {
      map['goal_minutes'] = Variable<int>(goalMinutes.value);
    }
    if (fallAsleepMinutes.present) {
      map['fall_asleep_minutes'] = Variable<int>(fallAsleepMinutes.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SleepSettingsCompanion(')
          ..write('id: $id, ')
          ..write('goalMinutes: $goalMinutes, ')
          ..write('fallAsleepMinutes: $fallAsleepMinutes, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $TrainingWeeksTable extends TrainingWeeks
    with TableInfo<$TrainingWeeksTable, TrainingWeekRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingWeeksTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> weekStartDate =
      GeneratedColumn<String>(
        'week_start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TrainingWeeksTable.$converterweekStartDate);
  static const VerificationMeta _trainingCountMeta = const VerificationMeta(
    'trainingCount',
  );
  @override
  late final GeneratedColumn<int> trainingCount = GeneratedColumn<int>(
    'training_count',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    weekStartDate,
    trainingCount,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_weeks';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingWeekRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('training_count')) {
      context.handle(
        _trainingCountMeta,
        trainingCount.isAcceptableOrUnknown(
          data['training_count']!,
          _trainingCountMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trainingCountMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekStartDate};
  @override
  TrainingWeekRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingWeekRow(
      weekStartDate: $TrainingWeeksTable.$converterweekStartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}week_start_date'],
        )!,
      ),
      trainingCount: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}training_count'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingWeeksTable createAlias(String alias) {
    return $TrainingWeeksTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterweekStartDate =
      const CalendarDateConverter();
}

class TrainingWeekRow extends DataClass implements Insertable<TrainingWeekRow> {
  /// The Monday the week starts on.
  final DateTime weekStartDate;

  /// How many trainings the week has, with or without a day.
  final int trainingCount;
  final DateTime updatedAt;
  const TrainingWeekRow({
    required this.weekStartDate,
    required this.trainingCount,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['week_start_date'] = Variable<String>(
        $TrainingWeeksTable.$converterweekStartDate.toSql(weekStartDate),
      );
    }
    map['training_count'] = Variable<int>(trainingCount);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingWeeksCompanion toCompanion(bool nullToAbsent) {
    return TrainingWeeksCompanion(
      weekStartDate: Value(weekStartDate),
      trainingCount: Value(trainingCount),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingWeekRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingWeekRow(
      weekStartDate: serializer.fromJson<DateTime>(json['weekStartDate']),
      trainingCount: serializer.fromJson<int>(json['trainingCount']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekStartDate': serializer.toJson<DateTime>(weekStartDate),
      'trainingCount': serializer.toJson<int>(trainingCount),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingWeekRow copyWith({
    DateTime? weekStartDate,
    int? trainingCount,
    DateTime? updatedAt,
  }) => TrainingWeekRow(
    weekStartDate: weekStartDate ?? this.weekStartDate,
    trainingCount: trainingCount ?? this.trainingCount,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrainingWeekRow copyWithCompanion(TrainingWeeksCompanion data) {
    return TrainingWeekRow(
      weekStartDate: data.weekStartDate.present
          ? data.weekStartDate.value
          : this.weekStartDate,
      trainingCount: data.trainingCount.present
          ? data.trainingCount.value
          : this.trainingCount,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingWeekRow(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('trainingCount: $trainingCount, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(weekStartDate, trainingCount, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingWeekRow &&
          other.weekStartDate == this.weekStartDate &&
          other.trainingCount == this.trainingCount &&
          other.updatedAt == this.updatedAt);
}

class TrainingWeeksCompanion extends UpdateCompanion<TrainingWeekRow> {
  final Value<DateTime> weekStartDate;
  final Value<int> trainingCount;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingWeeksCompanion({
    this.weekStartDate = const Value.absent(),
    this.trainingCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingWeeksCompanion.insert({
    required DateTime weekStartDate,
    required int trainingCount,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : weekStartDate = Value(weekStartDate),
       trainingCount = Value(trainingCount);
  static Insertable<TrainingWeekRow> custom({
    Expression<String>? weekStartDate,
    Expression<int>? trainingCount,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (weekStartDate != null) 'week_start_date': weekStartDate,
      if (trainingCount != null) 'training_count': trainingCount,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingWeeksCompanion copyWith({
    Value<DateTime>? weekStartDate,
    Value<int>? trainingCount,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingWeeksCompanion(
      weekStartDate: weekStartDate ?? this.weekStartDate,
      trainingCount: trainingCount ?? this.trainingCount,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekStartDate.present) {
      map['week_start_date'] = Variable<String>(
        $TrainingWeeksTable.$converterweekStartDate.toSql(weekStartDate.value),
      );
    }
    if (trainingCount.present) {
      map['training_count'] = Variable<int>(trainingCount.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingWeeksCompanion(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('trainingCount: $trainingCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingDaysTable extends TrainingDays
    with TableInfo<$TrainingDaysTable, TrainingDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingDaysTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> weekStartDate =
      GeneratedColumn<String>(
        'week_start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES training_weeks (week_start_date) ON DELETE CASCADE',
        ),
      ).withConverter<DateTime>($TrainingDaysTable.$converterweekStartDate);
  static const VerificationMeta _weekdayMeta = const VerificationMeta(
    'weekday',
  );
  @override
  late final GeneratedColumn<int> weekday = GeneratedColumn<int>(
    'weekday',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startMinuteOfDayMeta = const VerificationMeta(
    'startMinuteOfDay',
  );
  @override
  late final GeneratedColumn<int> startMinuteOfDay = GeneratedColumn<int>(
    'start_minute_of_day',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _updatedAtMeta = const VerificationMeta(
    'updatedAt',
  );
  @override
  late final GeneratedColumn<DateTime> updatedAt = GeneratedColumn<DateTime>(
    'updated_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
    clientDefault: DateTime.now,
  );
  @override
  List<GeneratedColumn> get $columns => [
    weekStartDate,
    weekday,
    startMinuteOfDay,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingDayRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('weekday')) {
      context.handle(
        _weekdayMeta,
        weekday.isAcceptableOrUnknown(data['weekday']!, _weekdayMeta),
      );
    } else if (isInserting) {
      context.missing(_weekdayMeta);
    }
    if (data.containsKey('start_minute_of_day')) {
      context.handle(
        _startMinuteOfDayMeta,
        startMinuteOfDay.isAcceptableOrUnknown(
          data['start_minute_of_day']!,
          _startMinuteOfDayMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_startMinuteOfDayMeta);
    }
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {weekStartDate, weekday};
  @override
  TrainingDayRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingDayRow(
      weekStartDate: $TrainingDaysTable.$converterweekStartDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}week_start_date'],
        )!,
      ),
      weekday: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weekday'],
      )!,
      startMinuteOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}start_minute_of_day'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingDaysTable createAlias(String alias) {
    return $TrainingDaysTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterweekStartDate =
      const CalendarDateConverter();
}

class TrainingDayRow extends DataClass implements Insertable<TrainingDayRow> {
  final DateTime weekStartDate;

  /// [DateTime.monday] (1) to [DateTime.sunday] (7).
  final int weekday;
  final int startMinuteOfDay;
  final DateTime updatedAt;
  const TrainingDayRow({
    required this.weekStartDate,
    required this.weekday,
    required this.startMinuteOfDay,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['week_start_date'] = Variable<String>(
        $TrainingDaysTable.$converterweekStartDate.toSql(weekStartDate),
      );
    }
    map['weekday'] = Variable<int>(weekday);
    map['start_minute_of_day'] = Variable<int>(startMinuteOfDay);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingDaysCompanion toCompanion(bool nullToAbsent) {
    return TrainingDaysCompanion(
      weekStartDate: Value(weekStartDate),
      weekday: Value(weekday),
      startMinuteOfDay: Value(startMinuteOfDay),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingDayRow(
      weekStartDate: serializer.fromJson<DateTime>(json['weekStartDate']),
      weekday: serializer.fromJson<int>(json['weekday']),
      startMinuteOfDay: serializer.fromJson<int>(json['startMinuteOfDay']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'weekStartDate': serializer.toJson<DateTime>(weekStartDate),
      'weekday': serializer.toJson<int>(weekday),
      'startMinuteOfDay': serializer.toJson<int>(startMinuteOfDay),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingDayRow copyWith({
    DateTime? weekStartDate,
    int? weekday,
    int? startMinuteOfDay,
    DateTime? updatedAt,
  }) => TrainingDayRow(
    weekStartDate: weekStartDate ?? this.weekStartDate,
    weekday: weekday ?? this.weekday,
    startMinuteOfDay: startMinuteOfDay ?? this.startMinuteOfDay,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrainingDayRow copyWithCompanion(TrainingDaysCompanion data) {
    return TrainingDayRow(
      weekStartDate: data.weekStartDate.present
          ? data.weekStartDate.value
          : this.weekStartDate,
      weekday: data.weekday.present ? data.weekday.value : this.weekday,
      startMinuteOfDay: data.startMinuteOfDay.present
          ? data.startMinuteOfDay.value
          : this.startMinuteOfDay,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingDayRow(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('weekday: $weekday, ')
          ..write('startMinuteOfDay: $startMinuteOfDay, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(weekStartDate, weekday, startMinuteOfDay, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingDayRow &&
          other.weekStartDate == this.weekStartDate &&
          other.weekday == this.weekday &&
          other.startMinuteOfDay == this.startMinuteOfDay &&
          other.updatedAt == this.updatedAt);
}

class TrainingDaysCompanion extends UpdateCompanion<TrainingDayRow> {
  final Value<DateTime> weekStartDate;
  final Value<int> weekday;
  final Value<int> startMinuteOfDay;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingDaysCompanion({
    this.weekStartDate = const Value.absent(),
    this.weekday = const Value.absent(),
    this.startMinuteOfDay = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingDaysCompanion.insert({
    required DateTime weekStartDate,
    required int weekday,
    required int startMinuteOfDay,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : weekStartDate = Value(weekStartDate),
       weekday = Value(weekday),
       startMinuteOfDay = Value(startMinuteOfDay);
  static Insertable<TrainingDayRow> custom({
    Expression<String>? weekStartDate,
    Expression<int>? weekday,
    Expression<int>? startMinuteOfDay,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (weekStartDate != null) 'week_start_date': weekStartDate,
      if (weekday != null) 'weekday': weekday,
      if (startMinuteOfDay != null) 'start_minute_of_day': startMinuteOfDay,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingDaysCompanion copyWith({
    Value<DateTime>? weekStartDate,
    Value<int>? weekday,
    Value<int>? startMinuteOfDay,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingDaysCompanion(
      weekStartDate: weekStartDate ?? this.weekStartDate,
      weekday: weekday ?? this.weekday,
      startMinuteOfDay: startMinuteOfDay ?? this.startMinuteOfDay,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (weekStartDate.present) {
      map['week_start_date'] = Variable<String>(
        $TrainingDaysTable.$converterweekStartDate.toSql(weekStartDate.value),
      );
    }
    if (weekday.present) {
      map['weekday'] = Variable<int>(weekday.value);
    }
    if (startMinuteOfDay.present) {
      map['start_minute_of_day'] = Variable<int>(startMinuteOfDay.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('TrainingDaysCompanion(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('weekday: $weekday, ')
          ..write('startMinuteOfDay: $startMinuteOfDay, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $SleepSettingsTable sleepSettings = $SleepSettingsTable(this);
  late final $TrainingWeeksTable trainingWeeks = $TrainingWeeksTable(this);
  late final $TrainingDaysTable trainingDays = $TrainingDaysTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    sleepSettings,
    trainingWeeks,
    trainingDays,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_weeks',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('training_days', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      required String firstName,
      required String lastName,
      Value<DateTime> updatedAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String> firstName,
      Value<String> lastName,
      Value<DateTime> updatedAt,
    });

class $$UserProfilesTableFilterComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$UserProfilesTableOrderingComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get firstName => $composableBuilder(
    column: $table.firstName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get lastName => $composableBuilder(
    column: $table.lastName,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$UserProfilesTableAnnotationComposer
    extends Composer<_$AppDatabase, $UserProfilesTable> {
  $$UserProfilesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get firstName =>
      $composableBuilder(column: $table.firstName, builder: (column) => column);

  GeneratedColumn<String> get lastName =>
      $composableBuilder(column: $table.lastName, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$UserProfilesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $UserProfilesTable,
          UserProfileRow,
          $$UserProfilesTableFilterComposer,
          $$UserProfilesTableOrderingComposer,
          $$UserProfilesTableAnnotationComposer,
          $$UserProfilesTableCreateCompanionBuilder,
          $$UserProfilesTableUpdateCompanionBuilder,
          (
            UserProfileRow,
            BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
          ),
          UserProfileRow,
          PrefetchHooks Function()
        > {
  $$UserProfilesTableTableManager(_$AppDatabase db, $UserProfilesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$UserProfilesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$UserProfilesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$UserProfilesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> firstName = const Value.absent(),
                Value<String> lastName = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                firstName: firstName,
                lastName: lastName,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String firstName,
                required String lastName,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                firstName: firstName,
                lastName: lastName,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$UserProfilesTable, UserProfileRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $UserProfilesTable,
                    UserProfileRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$UserProfilesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $UserProfilesTable,
      UserProfileRow,
      $$UserProfilesTableFilterComposer,
      $$UserProfilesTableOrderingComposer,
      $$UserProfilesTableAnnotationComposer,
      $$UserProfilesTableCreateCompanionBuilder,
      $$UserProfilesTableUpdateCompanionBuilder,
      (
        UserProfileRow,
        BaseReferences<_$AppDatabase, $UserProfilesTable, UserProfileRow>,
      ),
      UserProfileRow,
      PrefetchHooks Function()
    >;
typedef $$SleepSettingsTableCreateCompanionBuilder =
    SleepSettingsCompanion Function({
      Value<int> id,
      required int goalMinutes,
      required int fallAsleepMinutes,
      Value<DateTime> updatedAt,
    });
typedef $$SleepSettingsTableUpdateCompanionBuilder =
    SleepSettingsCompanion Function({
      Value<int> id,
      Value<int> goalMinutes,
      Value<int> fallAsleepMinutes,
      Value<DateTime> updatedAt,
    });

class $$SleepSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $SleepSettingsTable> {
  $$SleepSettingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get goalMinutes => $composableBuilder(
    column: $table.goalMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fallAsleepMinutes => $composableBuilder(
    column: $table.fallAsleepMinutes,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SleepSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $SleepSettingsTable> {
  $$SleepSettingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get id => $composableBuilder(
    column: $table.id,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get goalMinutes => $composableBuilder(
    column: $table.goalMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fallAsleepMinutes => $composableBuilder(
    column: $table.fallAsleepMinutes,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SleepSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SleepSettingsTable> {
  $$SleepSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get goalMinutes => $composableBuilder(
    column: $table.goalMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fallAsleepMinutes => $composableBuilder(
    column: $table.fallAsleepMinutes,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$SleepSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SleepSettingsTable,
          SleepSettingsRow,
          $$SleepSettingsTableFilterComposer,
          $$SleepSettingsTableOrderingComposer,
          $$SleepSettingsTableAnnotationComposer,
          $$SleepSettingsTableCreateCompanionBuilder,
          $$SleepSettingsTableUpdateCompanionBuilder,
          (
            SleepSettingsRow,
            BaseReferences<
              _$AppDatabase,
              $SleepSettingsTable,
              SleepSettingsRow
            >,
          ),
          SleepSettingsRow,
          PrefetchHooks Function()
        > {
  $$SleepSettingsTableTableManager(_$AppDatabase db, $SleepSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SleepSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SleepSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SleepSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> goalMinutes = const Value.absent(),
                Value<int> fallAsleepMinutes = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SleepSettingsCompanion(
                id: id,
                goalMinutes: goalMinutes,
                fallAsleepMinutes: fallAsleepMinutes,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int goalMinutes,
                required int fallAsleepMinutes,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => SleepSettingsCompanion.insert(
                id: id,
                goalMinutes: goalMinutes,
                fallAsleepMinutes: fallAsleepMinutes,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SleepSettingsTable, SleepSettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SleepSettingsTable,
                    SleepSettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SleepSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SleepSettingsTable,
      SleepSettingsRow,
      $$SleepSettingsTableFilterComposer,
      $$SleepSettingsTableOrderingComposer,
      $$SleepSettingsTableAnnotationComposer,
      $$SleepSettingsTableCreateCompanionBuilder,
      $$SleepSettingsTableUpdateCompanionBuilder,
      (
        SleepSettingsRow,
        BaseReferences<_$AppDatabase, $SleepSettingsTable, SleepSettingsRow>,
      ),
      SleepSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$TrainingWeeksTableCreateCompanionBuilder =
    TrainingWeeksCompanion Function({
      required DateTime weekStartDate,
      required int trainingCount,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$TrainingWeeksTableUpdateCompanionBuilder =
    TrainingWeeksCompanion Function({
      Value<DateTime> weekStartDate,
      Value<int> trainingCount,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TrainingWeeksTableReferences
    extends
        BaseReferences<_$AppDatabase, $TrainingWeeksTable, TrainingWeekRow> {
  $$TrainingWeeksTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$TrainingDaysTable, List<TrainingDayRow>>
  _trainingDaysRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trainingDays,
    aliasName:
        'training_weeks__week_start_date__training_days__week_start_date',
  );

  $$TrainingDaysTableProcessedTableManager get trainingDaysRefs {
    final manager = $$TrainingDaysTableTableManager($_db, $_db.trainingDays)
        .filter(
          (f) => f.weekStartDate.weekStartDate.sqlEquals(
            $_itemColumn<String>('week_start_date')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(_trainingDaysRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingWeeksTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingWeeksTable> {
  $$TrainingWeeksTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get weekStartDate => $composableBuilder(
    column: $table.weekStartDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get trainingCount => $composableBuilder(
    column: $table.trainingCount,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> trainingDaysRefs(
    Expression<bool> Function($$TrainingDaysTableFilterComposer f) f,
  ) {
    final $$TrainingDaysTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weekStartDate,
      referencedTable: $db.trainingDays,
      getReferencedColumn: (t) => t.weekStartDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingDaysTableFilterComposer(
            $db: $db,
            $table: $db.trainingDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingWeeksTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingWeeksTable> {
  $$TrainingWeeksTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get weekStartDate => $composableBuilder(
    column: $table.weekStartDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get trainingCount => $composableBuilder(
    column: $table.trainingCount,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingWeeksTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingWeeksTable> {
  $$TrainingWeeksTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get weekStartDate =>
      $composableBuilder(
        column: $table.weekStartDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get trainingCount => $composableBuilder(
    column: $table.trainingCount,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> trainingDaysRefs<T extends Object>(
    Expression<T> Function($$TrainingDaysTableAnnotationComposer a) f,
  ) {
    final $$TrainingDaysTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weekStartDate,
      referencedTable: $db.trainingDays,
      getReferencedColumn: (t) => t.weekStartDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingDaysTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingDays,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingWeeksTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingWeeksTable,
          TrainingWeekRow,
          $$TrainingWeeksTableFilterComposer,
          $$TrainingWeeksTableOrderingComposer,
          $$TrainingWeeksTableAnnotationComposer,
          $$TrainingWeeksTableCreateCompanionBuilder,
          $$TrainingWeeksTableUpdateCompanionBuilder,
          (TrainingWeekRow, $$TrainingWeeksTableReferences),
          TrainingWeekRow,
          PrefetchHooks Function({bool trainingDaysRefs})
        > {
  $$TrainingWeeksTableTableManager(_$AppDatabase db, $TrainingWeeksTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingWeeksTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingWeeksTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingWeeksTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> weekStartDate = const Value.absent(),
                Value<int> trainingCount = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingWeeksCompanion(
                weekStartDate: weekStartDate,
                trainingCount: trainingCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime weekStartDate,
                required int trainingCount,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingWeeksCompanion.insert(
                weekStartDate: weekStartDate,
                trainingCount: trainingCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingWeeksTable, TrainingWeekRow>(table),
                  $$TrainingWeeksTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({trainingDaysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [if (trainingDaysRefs) db.trainingDays],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (trainingDaysRefs)
                    await $_getPrefetchedDataByColumns<
                      TrainingWeekRow,
                      $TrainingWeeksTable,
                      TrainingDayRow,
                      $TrainingDaysTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingWeeksTableReferences
                          ._trainingDaysRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingWeeksTableReferences(
                            db,
                            table,
                            p0,
                          ).trainingDaysRefs,
                      currentColumn: 'week_start_date',
                      referencedColumn: 'week_start_date',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingWeeksTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingWeeksTable,
      TrainingWeekRow,
      $$TrainingWeeksTableFilterComposer,
      $$TrainingWeeksTableOrderingComposer,
      $$TrainingWeeksTableAnnotationComposer,
      $$TrainingWeeksTableCreateCompanionBuilder,
      $$TrainingWeeksTableUpdateCompanionBuilder,
      (TrainingWeekRow, $$TrainingWeeksTableReferences),
      TrainingWeekRow,
      PrefetchHooks Function({bool trainingDaysRefs})
    >;
typedef $$TrainingDaysTableCreateCompanionBuilder =
    TrainingDaysCompanion Function({
      required DateTime weekStartDate,
      required int weekday,
      required int startMinuteOfDay,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$TrainingDaysTableUpdateCompanionBuilder =
    TrainingDaysCompanion Function({
      Value<DateTime> weekStartDate,
      Value<int> weekday,
      Value<int> startMinuteOfDay,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TrainingDaysTableReferences
    extends BaseReferences<_$AppDatabase, $TrainingDaysTable, TrainingDayRow> {
  $$TrainingDaysTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static $TrainingWeeksTable _weekStartDateTable(_$AppDatabase db) =>
      db.trainingWeeks.createAlias(
        'training_days__week_start_date__training_weeks__week_start_date',
      );

  $$TrainingWeeksTableProcessedTableManager get weekStartDate {
    final $_column = $_itemColumn<String>('week_start_date')!;

    final manager = $$TrainingWeeksTableTableManager(
      $_db,
      $_db.trainingWeeks,
    ).filter((f) => f.weekStartDate.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_weekStartDateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TrainingDaysTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingDaysTable> {
  $$TrainingDaysTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingWeeksTableFilterComposer get weekStartDate {
    final $$TrainingWeeksTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weekStartDate,
      referencedTable: $db.trainingWeeks,
      getReferencedColumn: (t) => t.weekStartDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingWeeksTableFilterComposer(
            $db: $db,
            $table: $db.trainingWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingDaysTable> {
  $$TrainingDaysTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get weekday => $composableBuilder(
    column: $table.weekday,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingWeeksTableOrderingComposer get weekStartDate {
    final $$TrainingWeeksTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weekStartDate,
      referencedTable: $db.trainingWeeks,
      getReferencedColumn: (t) => t.weekStartDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingWeeksTableOrderingComposer(
            $db: $db,
            $table: $db.trainingWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingDaysTable> {
  $$TrainingDaysTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get weekday =>
      $composableBuilder(column: $table.weekday, builder: (column) => column);

  GeneratedColumn<int> get startMinuteOfDay => $composableBuilder(
    column: $table.startMinuteOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TrainingWeeksTableAnnotationComposer get weekStartDate {
    final $$TrainingWeeksTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.weekStartDate,
      referencedTable: $db.trainingWeeks,
      getReferencedColumn: (t) => t.weekStartDate,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingWeeksTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingWeeks,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingDaysTable,
          TrainingDayRow,
          $$TrainingDaysTableFilterComposer,
          $$TrainingDaysTableOrderingComposer,
          $$TrainingDaysTableAnnotationComposer,
          $$TrainingDaysTableCreateCompanionBuilder,
          $$TrainingDaysTableUpdateCompanionBuilder,
          (TrainingDayRow, $$TrainingDaysTableReferences),
          TrainingDayRow,
          PrefetchHooks Function({bool weekStartDate})
        > {
  $$TrainingDaysTableTableManager(_$AppDatabase db, $TrainingDaysTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingDaysTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingDaysTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingDaysTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> weekStartDate = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<int> startMinuteOfDay = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingDaysCompanion(
                weekStartDate: weekStartDate,
                weekday: weekday,
                startMinuteOfDay: startMinuteOfDay,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime weekStartDate,
                required int weekday,
                required int startMinuteOfDay,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingDaysCompanion.insert(
                weekStartDate: weekStartDate,
                weekday: weekday,
                startMinuteOfDay: startMinuteOfDay,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingDaysTable, TrainingDayRow>(table),
                  $$TrainingDaysTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({weekStartDate = false}) {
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
                    if (weekStartDate) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.weekStartDate,
                        referencedTable: $$TrainingDaysTableReferences
                            ._weekStartDateTable(db),
                        referencedColumn: $$TrainingDaysTableReferences
                            ._weekStartDateTable(db)
                            .weekStartDate,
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

typedef $$TrainingDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingDaysTable,
      TrainingDayRow,
      $$TrainingDaysTableFilterComposer,
      $$TrainingDaysTableOrderingComposer,
      $$TrainingDaysTableAnnotationComposer,
      $$TrainingDaysTableCreateCompanionBuilder,
      $$TrainingDaysTableUpdateCompanionBuilder,
      (TrainingDayRow, $$TrainingDaysTableReferences),
      TrainingDayRow,
      PrefetchHooks Function({bool weekStartDate})
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$SleepSettingsTableTableManager get sleepSettings =>
      $$SleepSettingsTableTableManager(_db, _db.sleepSettings);
  $$TrainingWeeksTableTableManager get trainingWeeks =>
      $$TrainingWeeksTableTableManager(_db, _db.trainingWeeks);
  $$TrainingDaysTableTableManager get trainingDays =>
      $$TrainingDaysTableTableManager(_db, _db.trainingDays);
}
