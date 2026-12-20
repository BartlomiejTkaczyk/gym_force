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
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> startDate =
      GeneratedColumn<String>(
        'start_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($UserProfilesTable.$converterstartDaten);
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
    firstName,
    lastName,
    startDate,
    updatedAt,
  ];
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
      startDate: $UserProfilesTable.$converterstartDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}start_date'],
        ),
      ),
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

  static TypeConverter<DateTime, String> $converterstartDate =
      const CalendarDateConverter();
  static TypeConverter<DateTime?, String?> $converterstartDaten =
      NullAwareTypeConverter.wrap($converterstartDate);
}

class UserProfileRow extends DataClass implements Insertable<UserProfileRow> {
  /// Always 1: the app has one user.
  final int id;
  final String firstName;
  final String lastName;

  /// The day the user started working on themselves; days before it are not
  /// rated. Null until it is set.
  final DateTime? startDate;
  final DateTime updatedAt;
  const UserProfileRow({
    required this.id,
    required this.firstName,
    required this.lastName,
    this.startDate,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['first_name'] = Variable<String>(firstName);
    map['last_name'] = Variable<String>(lastName);
    if (!nullToAbsent || startDate != null) {
      map['start_date'] = Variable<String>(
        $UserProfilesTable.$converterstartDaten.toSql(startDate),
      );
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  UserProfilesCompanion toCompanion(bool nullToAbsent) {
    return UserProfilesCompanion(
      id: Value(id),
      firstName: Value(firstName),
      lastName: Value(lastName),
      startDate: startDate == null && nullToAbsent
          ? const Value.absent()
          : Value(startDate),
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
      startDate: serializer.fromJson<DateTime?>(json['startDate']),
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
      'startDate': serializer.toJson<DateTime?>(startDate),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  UserProfileRow copyWith({
    int? id,
    String? firstName,
    String? lastName,
    Value<DateTime?> startDate = const Value.absent(),
    DateTime? updatedAt,
  }) => UserProfileRow(
    id: id ?? this.id,
    firstName: firstName ?? this.firstName,
    lastName: lastName ?? this.lastName,
    startDate: startDate.present ? startDate.value : this.startDate,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  UserProfileRow copyWithCompanion(UserProfilesCompanion data) {
    return UserProfileRow(
      id: data.id.present ? data.id.value : this.id,
      firstName: data.firstName.present ? data.firstName.value : this.firstName,
      lastName: data.lastName.present ? data.lastName.value : this.lastName,
      startDate: data.startDate.present ? data.startDate.value : this.startDate,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('UserProfileRow(')
          ..write('id: $id, ')
          ..write('firstName: $firstName, ')
          ..write('lastName: $lastName, ')
          ..write('startDate: $startDate, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, firstName, lastName, startDate, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is UserProfileRow &&
          other.id == this.id &&
          other.firstName == this.firstName &&
          other.lastName == this.lastName &&
          other.startDate == this.startDate &&
          other.updatedAt == this.updatedAt);
}

class UserProfilesCompanion extends UpdateCompanion<UserProfileRow> {
  final Value<int> id;
  final Value<String> firstName;
  final Value<String> lastName;
  final Value<DateTime?> startDate;
  final Value<DateTime> updatedAt;
  const UserProfilesCompanion({
    this.id = const Value.absent(),
    this.firstName = const Value.absent(),
    this.lastName = const Value.absent(),
    this.startDate = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  UserProfilesCompanion.insert({
    this.id = const Value.absent(),
    required String firstName,
    required String lastName,
    this.startDate = const Value.absent(),
    this.updatedAt = const Value.absent(),
  }) : firstName = Value(firstName),
       lastName = Value(lastName);
  static Insertable<UserProfileRow> custom({
    Expression<int>? id,
    Expression<String>? firstName,
    Expression<String>? lastName,
    Expression<String>? startDate,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (firstName != null) 'first_name': firstName,
      if (lastName != null) 'last_name': lastName,
      if (startDate != null) 'start_date': startDate,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  UserProfilesCompanion copyWith({
    Value<int>? id,
    Value<String>? firstName,
    Value<String>? lastName,
    Value<DateTime?>? startDate,
    Value<DateTime>? updatedAt,
  }) {
    return UserProfilesCompanion(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      lastName: lastName ?? this.lastName,
      startDate: startDate ?? this.startDate,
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
    if (startDate.present) {
      map['start_date'] = Variable<String>(
        $UserProfilesTable.$converterstartDaten.toSql(startDate.value),
      );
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
          ..write('startDate: $startDate, ')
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

class $WeeklyTrainingSchedulesTable extends WeeklyTrainingSchedules
    with TableInfo<$WeeklyTrainingSchedulesTable, WeeklyTrainingScheduleRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeeklyTrainingSchedulesTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> weekStartDate =
      GeneratedColumn<String>(
        'week_start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $WeeklyTrainingSchedulesTable.$converterweekStartDate,
      );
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
  static const String $name = 'weekly_training_schedules';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeeklyTrainingScheduleRow> instance, {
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
  WeeklyTrainingScheduleRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeeklyTrainingScheduleRow(
      weekStartDate: $WeeklyTrainingSchedulesTable.$converterweekStartDate
          .fromSql(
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
  $WeeklyTrainingSchedulesTable createAlias(String alias) {
    return $WeeklyTrainingSchedulesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterweekStartDate =
      const CalendarDateConverter();
}

class WeeklyTrainingScheduleRow extends DataClass
    implements Insertable<WeeklyTrainingScheduleRow> {
  /// The Monday the week starts on.
  final DateTime weekStartDate;

  /// How many trainings the week has, with or without a day.
  final int trainingCount;
  final DateTime updatedAt;
  const WeeklyTrainingScheduleRow({
    required this.weekStartDate,
    required this.trainingCount,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['week_start_date'] = Variable<String>(
        $WeeklyTrainingSchedulesTable.$converterweekStartDate.toSql(
          weekStartDate,
        ),
      );
    }
    map['training_count'] = Variable<int>(trainingCount);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WeeklyTrainingSchedulesCompanion toCompanion(bool nullToAbsent) {
    return WeeklyTrainingSchedulesCompanion(
      weekStartDate: Value(weekStartDate),
      trainingCount: Value(trainingCount),
      updatedAt: Value(updatedAt),
    );
  }

  factory WeeklyTrainingScheduleRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeeklyTrainingScheduleRow(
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

  WeeklyTrainingScheduleRow copyWith({
    DateTime? weekStartDate,
    int? trainingCount,
    DateTime? updatedAt,
  }) => WeeklyTrainingScheduleRow(
    weekStartDate: weekStartDate ?? this.weekStartDate,
    trainingCount: trainingCount ?? this.trainingCount,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WeeklyTrainingScheduleRow copyWithCompanion(
    WeeklyTrainingSchedulesCompanion data,
  ) {
    return WeeklyTrainingScheduleRow(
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
    return (StringBuffer('WeeklyTrainingScheduleRow(')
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
      (other is WeeklyTrainingScheduleRow &&
          other.weekStartDate == this.weekStartDate &&
          other.trainingCount == this.trainingCount &&
          other.updatedAt == this.updatedAt);
}

class WeeklyTrainingSchedulesCompanion
    extends UpdateCompanion<WeeklyTrainingScheduleRow> {
  final Value<DateTime> weekStartDate;
  final Value<int> trainingCount;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WeeklyTrainingSchedulesCompanion({
    this.weekStartDate = const Value.absent(),
    this.trainingCount = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeeklyTrainingSchedulesCompanion.insert({
    required DateTime weekStartDate,
    required int trainingCount,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : weekStartDate = Value(weekStartDate),
       trainingCount = Value(trainingCount);
  static Insertable<WeeklyTrainingScheduleRow> custom({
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

  WeeklyTrainingSchedulesCompanion copyWith({
    Value<DateTime>? weekStartDate,
    Value<int>? trainingCount,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return WeeklyTrainingSchedulesCompanion(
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
        $WeeklyTrainingSchedulesTable.$converterweekStartDate.toSql(
          weekStartDate.value,
        ),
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
    return (StringBuffer('WeeklyTrainingSchedulesCompanion(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('trainingCount: $trainingCount, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ScheduledTrainingDaysTable extends ScheduledTrainingDays
    with TableInfo<$ScheduledTrainingDaysTable, ScheduledTrainingDayRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ScheduledTrainingDaysTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> weekStartDate =
      GeneratedColumn<String>(
        'week_start_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
        defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES weekly_training_schedules (week_start_date) ON DELETE CASCADE',
        ),
      ).withConverter<DateTime>(
        $ScheduledTrainingDaysTable.$converterweekStartDate,
      );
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
  static const String $name = 'scheduled_training_days';
  @override
  VerificationContext validateIntegrity(
    Insertable<ScheduledTrainingDayRow> instance, {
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
  ScheduledTrainingDayRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ScheduledTrainingDayRow(
      weekStartDate: $ScheduledTrainingDaysTable.$converterweekStartDate
          .fromSql(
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
  $ScheduledTrainingDaysTable createAlias(String alias) {
    return $ScheduledTrainingDaysTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterweekStartDate =
      const CalendarDateConverter();
}

class ScheduledTrainingDayRow extends DataClass
    implements Insertable<ScheduledTrainingDayRow> {
  final DateTime weekStartDate;

  /// [DateTime.monday] (1) to [DateTime.sunday] (7).
  final int weekday;
  final int startMinuteOfDay;
  final DateTime updatedAt;
  const ScheduledTrainingDayRow({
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
        $ScheduledTrainingDaysTable.$converterweekStartDate.toSql(
          weekStartDate,
        ),
      );
    }
    map['weekday'] = Variable<int>(weekday);
    map['start_minute_of_day'] = Variable<int>(startMinuteOfDay);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ScheduledTrainingDaysCompanion toCompanion(bool nullToAbsent) {
    return ScheduledTrainingDaysCompanion(
      weekStartDate: Value(weekStartDate),
      weekday: Value(weekday),
      startMinuteOfDay: Value(startMinuteOfDay),
      updatedAt: Value(updatedAt),
    );
  }

  factory ScheduledTrainingDayRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ScheduledTrainingDayRow(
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

  ScheduledTrainingDayRow copyWith({
    DateTime? weekStartDate,
    int? weekday,
    int? startMinuteOfDay,
    DateTime? updatedAt,
  }) => ScheduledTrainingDayRow(
    weekStartDate: weekStartDate ?? this.weekStartDate,
    weekday: weekday ?? this.weekday,
    startMinuteOfDay: startMinuteOfDay ?? this.startMinuteOfDay,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ScheduledTrainingDayRow copyWithCompanion(
    ScheduledTrainingDaysCompanion data,
  ) {
    return ScheduledTrainingDayRow(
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
    return (StringBuffer('ScheduledTrainingDayRow(')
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
      (other is ScheduledTrainingDayRow &&
          other.weekStartDate == this.weekStartDate &&
          other.weekday == this.weekday &&
          other.startMinuteOfDay == this.startMinuteOfDay &&
          other.updatedAt == this.updatedAt);
}

class ScheduledTrainingDaysCompanion
    extends UpdateCompanion<ScheduledTrainingDayRow> {
  final Value<DateTime> weekStartDate;
  final Value<int> weekday;
  final Value<int> startMinuteOfDay;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ScheduledTrainingDaysCompanion({
    this.weekStartDate = const Value.absent(),
    this.weekday = const Value.absent(),
    this.startMinuteOfDay = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ScheduledTrainingDaysCompanion.insert({
    required DateTime weekStartDate,
    required int weekday,
    required int startMinuteOfDay,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : weekStartDate = Value(weekStartDate),
       weekday = Value(weekday),
       startMinuteOfDay = Value(startMinuteOfDay);
  static Insertable<ScheduledTrainingDayRow> custom({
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

  ScheduledTrainingDaysCompanion copyWith({
    Value<DateTime>? weekStartDate,
    Value<int>? weekday,
    Value<int>? startMinuteOfDay,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ScheduledTrainingDaysCompanion(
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
        $ScheduledTrainingDaysTable.$converterweekStartDate.toSql(
          weekStartDate.value,
        ),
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
    return (StringBuffer('ScheduledTrainingDaysCompanion(')
          ..write('weekStartDate: $weekStartDate, ')
          ..write('weekday: $weekday, ')
          ..write('startMinuteOfDay: $startMinuteOfDay, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingLogsTable extends TrainingLogs
    with TableInfo<$TrainingLogsTable, TrainingLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingLogsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> trainingDate =
      GeneratedColumn<String>(
        'training_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TrainingLogsTable.$convertertrainingDate);
  static const VerificationMeta _statusMeta = const VerificationMeta('status');
  @override
  late final GeneratedColumn<String> status = GeneratedColumn<String>(
    'status',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _startedAtMeta = const VerificationMeta(
    'startedAt',
  );
  @override
  late final GeneratedColumn<DateTime> startedAt = GeneratedColumn<DateTime>(
    'started_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _finishedAtMeta = const VerificationMeta(
    'finishedAt',
  );
  @override
  late final GeneratedColumn<DateTime> finishedAt = GeneratedColumn<DateTime>(
    'finished_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _openExerciseIdMeta = const VerificationMeta(
    'openExerciseId',
  );
  @override
  late final GeneratedColumn<String> openExerciseId = GeneratedColumn<String>(
    'open_exercise_id',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _isExtraMeta = const VerificationMeta(
    'isExtra',
  );
  @override
  late final GeneratedColumn<bool> isExtra = GeneratedColumn<bool>(
    'is_extra',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("is_extra" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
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
    trainingDate,
    status,
    startedAt,
    finishedAt,
    planId,
    openExerciseId,
    isExtra,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_logs';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('status')) {
      context.handle(
        _statusMeta,
        status.isAcceptableOrUnknown(data['status']!, _statusMeta),
      );
    } else if (isInserting) {
      context.missing(_statusMeta);
    }
    if (data.containsKey('started_at')) {
      context.handle(
        _startedAtMeta,
        startedAt.isAcceptableOrUnknown(data['started_at']!, _startedAtMeta),
      );
    }
    if (data.containsKey('finished_at')) {
      context.handle(
        _finishedAtMeta,
        finishedAt.isAcceptableOrUnknown(data['finished_at']!, _finishedAtMeta),
      );
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    }
    if (data.containsKey('open_exercise_id')) {
      context.handle(
        _openExerciseIdMeta,
        openExerciseId.isAcceptableOrUnknown(
          data['open_exercise_id']!,
          _openExerciseIdMeta,
        ),
      );
    }
    if (data.containsKey('is_extra')) {
      context.handle(
        _isExtraMeta,
        isExtra.isAcceptableOrUnknown(data['is_extra']!, _isExtraMeta),
      );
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
  TrainingLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingLogRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      trainingDate: $TrainingLogsTable.$convertertrainingDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}training_date'],
        )!,
      ),
      status: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}status'],
      )!,
      startedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}started_at'],
      ),
      finishedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}finished_at'],
      ),
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      ),
      openExerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}open_exercise_id'],
      ),
      isExtra: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}is_extra'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingLogsTable createAlias(String alias) {
    return $TrainingLogsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertertrainingDate =
      const CalendarDateConverter();
}

class TrainingLogRow extends DataClass implements Insertable<TrainingLogRow> {
  /// A UUID. The date is not the key, as a training moved to another day
  /// keeps its row and sets.
  final String id;

  /// The day of the training. Not unique in the table, so that two
  /// trainings can swap days; the week plan keeps one a day.
  final DateTime trainingDate;

  /// The name of what it is set to: `active` while it is going on, `done`
  /// or `missed`.
  final String status;

  /// When it was started; null for one set done or missed without a start.
  final DateTime? startedAt;

  /// When it was ended or set done.
  final DateTime? finishedAt;

  /// 'A' or 'B'; null until a plan is chosen for it.
  final String? planId;

  /// The exercise shown on the training screen; null for the first one.
  final String? openExerciseId;

  /// Whether it is an extra training: one done on a day the plan of its
  /// week has no training on. It is not one of the trainings of the week.
  final bool isExtra;
  final DateTime updatedAt;
  const TrainingLogRow({
    required this.id,
    required this.trainingDate,
    required this.status,
    this.startedAt,
    this.finishedAt,
    this.planId,
    this.openExerciseId,
    required this.isExtra,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['training_date'] = Variable<String>(
        $TrainingLogsTable.$convertertrainingDate.toSql(trainingDate),
      );
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    if (!nullToAbsent || planId != null) {
      map['plan_id'] = Variable<String>(planId);
    }
    if (!nullToAbsent || openExerciseId != null) {
      map['open_exercise_id'] = Variable<String>(openExerciseId);
    }
    map['is_extra'] = Variable<bool>(isExtra);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingLogsCompanion toCompanion(bool nullToAbsent) {
    return TrainingLogsCompanion(
      id: Value(id),
      trainingDate: Value(trainingDate),
      status: Value(status),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      planId: planId == null && nullToAbsent
          ? const Value.absent()
          : Value(planId),
      openExerciseId: openExerciseId == null && nullToAbsent
          ? const Value.absent()
          : Value(openExerciseId),
      isExtra: Value(isExtra),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingLogRow(
      id: serializer.fromJson<String>(json['id']),
      trainingDate: serializer.fromJson<DateTime>(json['trainingDate']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      planId: serializer.fromJson<String?>(json['planId']),
      openExerciseId: serializer.fromJson<String?>(json['openExerciseId']),
      isExtra: serializer.fromJson<bool>(json['isExtra']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'trainingDate': serializer.toJson<DateTime>(trainingDate),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'planId': serializer.toJson<String?>(planId),
      'openExerciseId': serializer.toJson<String?>(openExerciseId),
      'isExtra': serializer.toJson<bool>(isExtra),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingLogRow copyWith({
    String? id,
    DateTime? trainingDate,
    String? status,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> finishedAt = const Value.absent(),
    Value<String?> planId = const Value.absent(),
    Value<String?> openExerciseId = const Value.absent(),
    bool? isExtra,
    DateTime? updatedAt,
  }) => TrainingLogRow(
    id: id ?? this.id,
    trainingDate: trainingDate ?? this.trainingDate,
    status: status ?? this.status,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    planId: planId.present ? planId.value : this.planId,
    openExerciseId: openExerciseId.present
        ? openExerciseId.value
        : this.openExerciseId,
    isExtra: isExtra ?? this.isExtra,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrainingLogRow copyWithCompanion(TrainingLogsCompanion data) {
    return TrainingLogRow(
      id: data.id.present ? data.id.value : this.id,
      trainingDate: data.trainingDate.present
          ? data.trainingDate.value
          : this.trainingDate,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      planId: data.planId.present ? data.planId.value : this.planId,
      openExerciseId: data.openExerciseId.present
          ? data.openExerciseId.value
          : this.openExerciseId,
      isExtra: data.isExtra.present ? data.isExtra.value : this.isExtra,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingLogRow(')
          ..write('id: $id, ')
          ..write('trainingDate: $trainingDate, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('planId: $planId, ')
          ..write('openExerciseId: $openExerciseId, ')
          ..write('isExtra: $isExtra, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    trainingDate,
    status,
    startedAt,
    finishedAt,
    planId,
    openExerciseId,
    isExtra,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingLogRow &&
          other.id == this.id &&
          other.trainingDate == this.trainingDate &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.planId == this.planId &&
          other.openExerciseId == this.openExerciseId &&
          other.isExtra == this.isExtra &&
          other.updatedAt == this.updatedAt);
}

class TrainingLogsCompanion extends UpdateCompanion<TrainingLogRow> {
  final Value<String> id;
  final Value<DateTime> trainingDate;
  final Value<String> status;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<String?> planId;
  final Value<String?> openExerciseId;
  final Value<bool> isExtra;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingLogsCompanion({
    this.id = const Value.absent(),
    this.trainingDate = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.planId = const Value.absent(),
    this.openExerciseId = const Value.absent(),
    this.isExtra = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingLogsCompanion.insert({
    required String id,
    required DateTime trainingDate,
    required String status,
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.planId = const Value.absent(),
    this.openExerciseId = const Value.absent(),
    this.isExtra = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       trainingDate = Value(trainingDate),
       status = Value(status);
  static Insertable<TrainingLogRow> custom({
    Expression<String>? id,
    Expression<String>? trainingDate,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<String>? planId,
    Expression<String>? openExerciseId,
    Expression<bool>? isExtra,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (trainingDate != null) 'training_date': trainingDate,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (planId != null) 'plan_id': planId,
      if (openExerciseId != null) 'open_exercise_id': openExerciseId,
      if (isExtra != null) 'is_extra': isExtra,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingLogsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? trainingDate,
    Value<String>? status,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? finishedAt,
    Value<String?>? planId,
    Value<String?>? openExerciseId,
    Value<bool>? isExtra,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingLogsCompanion(
      id: id ?? this.id,
      trainingDate: trainingDate ?? this.trainingDate,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      planId: planId ?? this.planId,
      openExerciseId: openExerciseId ?? this.openExerciseId,
      isExtra: isExtra ?? this.isExtra,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (trainingDate.present) {
      map['training_date'] = Variable<String>(
        $TrainingLogsTable.$convertertrainingDate.toSql(trainingDate.value),
      );
    }
    if (status.present) {
      map['status'] = Variable<String>(status.value);
    }
    if (startedAt.present) {
      map['started_at'] = Variable<DateTime>(startedAt.value);
    }
    if (finishedAt.present) {
      map['finished_at'] = Variable<DateTime>(finishedAt.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (openExerciseId.present) {
      map['open_exercise_id'] = Variable<String>(openExerciseId.value);
    }
    if (isExtra.present) {
      map['is_extra'] = Variable<bool>(isExtra.value);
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
    return (StringBuffer('TrainingLogsCompanion(')
          ..write('id: $id, ')
          ..write('trainingDate: $trainingDate, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('planId: $planId, ')
          ..write('openExerciseId: $openExerciseId, ')
          ..write('isExtra: $isExtra, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingPlansTable extends TrainingPlans
    with TableInfo<$TrainingPlansTable, TrainingPlanRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingPlansTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _focusMeta = const VerificationMeta('focus');
  @override
  late final GeneratedColumn<String> focus = GeneratedColumn<String>(
    'focus',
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
  List<GeneratedColumn> get $columns => [id, focus, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_plans';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingPlanRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('focus')) {
      context.handle(
        _focusMeta,
        focus.isAcceptableOrUnknown(data['focus']!, _focusMeta),
      );
    } else if (isInserting) {
      context.missing(_focusMeta);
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
  TrainingPlanRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingPlanRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      focus: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}focus'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingPlansTable createAlias(String alias) {
    return $TrainingPlansTable(attachedDatabase, alias);
  }
}

class TrainingPlanRow extends DataClass implements Insertable<TrainingPlanRow> {
  /// 'A' or 'B'.
  final String id;

  /// The muscle groups the plan works, e.g. "Nogi, plecy, klatka".
  final String focus;
  final DateTime updatedAt;
  const TrainingPlanRow({
    required this.id,
    required this.focus,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['focus'] = Variable<String>(focus);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingPlansCompanion toCompanion(bool nullToAbsent) {
    return TrainingPlansCompanion(
      id: Value(id),
      focus: Value(focus),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingPlanRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingPlanRow(
      id: serializer.fromJson<String>(json['id']),
      focus: serializer.fromJson<String>(json['focus']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'focus': serializer.toJson<String>(focus),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingPlanRow copyWith({String? id, String? focus, DateTime? updatedAt}) =>
      TrainingPlanRow(
        id: id ?? this.id,
        focus: focus ?? this.focus,
        updatedAt: updatedAt ?? this.updatedAt,
      );
  TrainingPlanRow copyWithCompanion(TrainingPlansCompanion data) {
    return TrainingPlanRow(
      id: data.id.present ? data.id.value : this.id,
      focus: data.focus.present ? data.focus.value : this.focus,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingPlanRow(')
          ..write('id: $id, ')
          ..write('focus: $focus, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, focus, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingPlanRow &&
          other.id == this.id &&
          other.focus == this.focus &&
          other.updatedAt == this.updatedAt);
}

class TrainingPlansCompanion extends UpdateCompanion<TrainingPlanRow> {
  final Value<String> id;
  final Value<String> focus;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingPlansCompanion({
    this.id = const Value.absent(),
    this.focus = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingPlansCompanion.insert({
    required String id,
    required String focus,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       focus = Value(focus);
  static Insertable<TrainingPlanRow> custom({
    Expression<String>? id,
    Expression<String>? focus,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (focus != null) 'focus': focus,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingPlansCompanion copyWith({
    Value<String>? id,
    Value<String>? focus,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingPlansCompanion(
      id: id ?? this.id,
      focus: focus ?? this.focus,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (focus.present) {
      map['focus'] = Variable<String>(focus.value);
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
    return (StringBuffer('TrainingPlansCompanion(')
          ..write('id: $id, ')
          ..write('focus: $focus, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $PlanExercisesTable extends PlanExercises
    with TableInfo<$PlanExercisesTable, PlanExerciseRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $PlanExercisesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _planIdMeta = const VerificationMeta('planId');
  @override
  late final GeneratedColumn<String> planId = GeneratedColumn<String>(
    'plan_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES training_plans (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _setsMeta = const VerificationMeta('sets');
  @override
  late final GeneratedColumn<int> sets = GeneratedColumn<int>(
    'sets',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<String> reps = GeneratedColumn<String>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _howToMeta = const VerificationMeta('howTo');
  @override
  late final GeneratedColumn<String> howTo = GeneratedColumn<String>(
    'how_to',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _videoUrlMeta = const VerificationMeta(
    'videoUrl',
  );
  @override
  late final GeneratedColumn<String> videoUrl = GeneratedColumn<String>(
    'video_url',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _restSecondsMeta = const VerificationMeta(
    'restSeconds',
  );
  @override
  late final GeneratedColumn<int> restSeconds = GeneratedColumn<int>(
    'rest_seconds',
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
    planId,
    position,
    name,
    sets,
    reps,
    howTo,
    videoUrl,
    restSeconds,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'plan_exercises';
  @override
  VerificationContext validateIntegrity(
    Insertable<PlanExerciseRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('plan_id')) {
      context.handle(
        _planIdMeta,
        planId.isAcceptableOrUnknown(data['plan_id']!, _planIdMeta),
      );
    } else if (isInserting) {
      context.missing(_planIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('sets')) {
      context.handle(
        _setsMeta,
        sets.isAcceptableOrUnknown(data['sets']!, _setsMeta),
      );
    } else if (isInserting) {
      context.missing(_setsMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('how_to')) {
      context.handle(
        _howToMeta,
        howTo.isAcceptableOrUnknown(data['how_to']!, _howToMeta),
      );
    } else if (isInserting) {
      context.missing(_howToMeta);
    }
    if (data.containsKey('video_url')) {
      context.handle(
        _videoUrlMeta,
        videoUrl.isAcceptableOrUnknown(data['video_url']!, _videoUrlMeta),
      );
    }
    if (data.containsKey('rest_seconds')) {
      context.handle(
        _restSecondsMeta,
        restSeconds.isAcceptableOrUnknown(
          data['rest_seconds']!,
          _restSecondsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_restSecondsMeta);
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
  PlanExerciseRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return PlanExerciseRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      planId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}plan_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      sets: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}sets'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}reps'],
      )!,
      howTo: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}how_to'],
      )!,
      videoUrl: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}video_url'],
      ),
      restSeconds: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}rest_seconds'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $PlanExercisesTable createAlias(String alias) {
    return $PlanExercisesTable(attachedDatabase, alias);
  }
}

class PlanExerciseRow extends DataClass implements Insertable<PlanExerciseRow> {
  /// A UUID.
  final String id;
  final String planId;

  /// The place in the plan, from 0.
  final int position;
  final String name;
  final int sets;

  /// The repetitions of a set as typed, e.g. "10" or "8–10".
  final String reps;

  /// How to do the exercise, one step per line; empty when not described.
  final String howTo;
  final String? videoUrl;

  /// The rest between sets.
  final int restSeconds;
  final DateTime updatedAt;
  const PlanExerciseRow({
    required this.id,
    required this.planId,
    required this.position,
    required this.name,
    required this.sets,
    required this.reps,
    required this.howTo,
    this.videoUrl,
    required this.restSeconds,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['plan_id'] = Variable<String>(planId);
    map['position'] = Variable<int>(position);
    map['name'] = Variable<String>(name);
    map['sets'] = Variable<int>(sets);
    map['reps'] = Variable<String>(reps);
    map['how_to'] = Variable<String>(howTo);
    if (!nullToAbsent || videoUrl != null) {
      map['video_url'] = Variable<String>(videoUrl);
    }
    map['rest_seconds'] = Variable<int>(restSeconds);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  PlanExercisesCompanion toCompanion(bool nullToAbsent) {
    return PlanExercisesCompanion(
      id: Value(id),
      planId: Value(planId),
      position: Value(position),
      name: Value(name),
      sets: Value(sets),
      reps: Value(reps),
      howTo: Value(howTo),
      videoUrl: videoUrl == null && nullToAbsent
          ? const Value.absent()
          : Value(videoUrl),
      restSeconds: Value(restSeconds),
      updatedAt: Value(updatedAt),
    );
  }

  factory PlanExerciseRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return PlanExerciseRow(
      id: serializer.fromJson<String>(json['id']),
      planId: serializer.fromJson<String>(json['planId']),
      position: serializer.fromJson<int>(json['position']),
      name: serializer.fromJson<String>(json['name']),
      sets: serializer.fromJson<int>(json['sets']),
      reps: serializer.fromJson<String>(json['reps']),
      howTo: serializer.fromJson<String>(json['howTo']),
      videoUrl: serializer.fromJson<String?>(json['videoUrl']),
      restSeconds: serializer.fromJson<int>(json['restSeconds']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'planId': serializer.toJson<String>(planId),
      'position': serializer.toJson<int>(position),
      'name': serializer.toJson<String>(name),
      'sets': serializer.toJson<int>(sets),
      'reps': serializer.toJson<String>(reps),
      'howTo': serializer.toJson<String>(howTo),
      'videoUrl': serializer.toJson<String?>(videoUrl),
      'restSeconds': serializer.toJson<int>(restSeconds),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  PlanExerciseRow copyWith({
    String? id,
    String? planId,
    int? position,
    String? name,
    int? sets,
    String? reps,
    String? howTo,
    Value<String?> videoUrl = const Value.absent(),
    int? restSeconds,
    DateTime? updatedAt,
  }) => PlanExerciseRow(
    id: id ?? this.id,
    planId: planId ?? this.planId,
    position: position ?? this.position,
    name: name ?? this.name,
    sets: sets ?? this.sets,
    reps: reps ?? this.reps,
    howTo: howTo ?? this.howTo,
    videoUrl: videoUrl.present ? videoUrl.value : this.videoUrl,
    restSeconds: restSeconds ?? this.restSeconds,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  PlanExerciseRow copyWithCompanion(PlanExercisesCompanion data) {
    return PlanExerciseRow(
      id: data.id.present ? data.id.value : this.id,
      planId: data.planId.present ? data.planId.value : this.planId,
      position: data.position.present ? data.position.value : this.position,
      name: data.name.present ? data.name.value : this.name,
      sets: data.sets.present ? data.sets.value : this.sets,
      reps: data.reps.present ? data.reps.value : this.reps,
      howTo: data.howTo.present ? data.howTo.value : this.howTo,
      videoUrl: data.videoUrl.present ? data.videoUrl.value : this.videoUrl,
      restSeconds: data.restSeconds.present
          ? data.restSeconds.value
          : this.restSeconds,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('PlanExerciseRow(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('howTo: $howTo, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planId,
    position,
    name,
    sets,
    reps,
    howTo,
    videoUrl,
    restSeconds,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is PlanExerciseRow &&
          other.id == this.id &&
          other.planId == this.planId &&
          other.position == this.position &&
          other.name == this.name &&
          other.sets == this.sets &&
          other.reps == this.reps &&
          other.howTo == this.howTo &&
          other.videoUrl == this.videoUrl &&
          other.restSeconds == this.restSeconds &&
          other.updatedAt == this.updatedAt);
}

class PlanExercisesCompanion extends UpdateCompanion<PlanExerciseRow> {
  final Value<String> id;
  final Value<String> planId;
  final Value<int> position;
  final Value<String> name;
  final Value<int> sets;
  final Value<String> reps;
  final Value<String> howTo;
  final Value<String?> videoUrl;
  final Value<int> restSeconds;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const PlanExercisesCompanion({
    this.id = const Value.absent(),
    this.planId = const Value.absent(),
    this.position = const Value.absent(),
    this.name = const Value.absent(),
    this.sets = const Value.absent(),
    this.reps = const Value.absent(),
    this.howTo = const Value.absent(),
    this.videoUrl = const Value.absent(),
    this.restSeconds = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  PlanExercisesCompanion.insert({
    required String id,
    required String planId,
    required int position,
    required String name,
    required int sets,
    required String reps,
    required String howTo,
    this.videoUrl = const Value.absent(),
    required int restSeconds,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       planId = Value(planId),
       position = Value(position),
       name = Value(name),
       sets = Value(sets),
       reps = Value(reps),
       howTo = Value(howTo),
       restSeconds = Value(restSeconds);
  static Insertable<PlanExerciseRow> custom({
    Expression<String>? id,
    Expression<String>? planId,
    Expression<int>? position,
    Expression<String>? name,
    Expression<int>? sets,
    Expression<String>? reps,
    Expression<String>? howTo,
    Expression<String>? videoUrl,
    Expression<int>? restSeconds,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planId != null) 'plan_id': planId,
      if (position != null) 'position': position,
      if (name != null) 'name': name,
      if (sets != null) 'sets': sets,
      if (reps != null) 'reps': reps,
      if (howTo != null) 'how_to': howTo,
      if (videoUrl != null) 'video_url': videoUrl,
      if (restSeconds != null) 'rest_seconds': restSeconds,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  PlanExercisesCompanion copyWith({
    Value<String>? id,
    Value<String>? planId,
    Value<int>? position,
    Value<String>? name,
    Value<int>? sets,
    Value<String>? reps,
    Value<String>? howTo,
    Value<String?>? videoUrl,
    Value<int>? restSeconds,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return PlanExercisesCompanion(
      id: id ?? this.id,
      planId: planId ?? this.planId,
      position: position ?? this.position,
      name: name ?? this.name,
      sets: sets ?? this.sets,
      reps: reps ?? this.reps,
      howTo: howTo ?? this.howTo,
      videoUrl: videoUrl ?? this.videoUrl,
      restSeconds: restSeconds ?? this.restSeconds,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (planId.present) {
      map['plan_id'] = Variable<String>(planId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (sets.present) {
      map['sets'] = Variable<int>(sets.value);
    }
    if (reps.present) {
      map['reps'] = Variable<String>(reps.value);
    }
    if (howTo.present) {
      map['how_to'] = Variable<String>(howTo.value);
    }
    if (videoUrl.present) {
      map['video_url'] = Variable<String>(videoUrl.value);
    }
    if (restSeconds.present) {
      map['rest_seconds'] = Variable<int>(restSeconds.value);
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
    return (StringBuffer('PlanExercisesCompanion(')
          ..write('id: $id, ')
          ..write('planId: $planId, ')
          ..write('position: $position, ')
          ..write('name: $name, ')
          ..write('sets: $sets, ')
          ..write('reps: $reps, ')
          ..write('howTo: $howTo, ')
          ..write('videoUrl: $videoUrl, ')
          ..write('restSeconds: $restSeconds, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $TrainingSetsLogTable extends TrainingSetsLog
    with TableInfo<$TrainingSetsLogTable, TrainingSetsLogRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingSetsLogTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _trainingLogIdMeta = const VerificationMeta(
    'trainingLogId',
  );
  @override
  late final GeneratedColumn<String> trainingLogId = GeneratedColumn<String>(
    'training_log_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES training_logs (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plan_exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _repsMeta = const VerificationMeta('reps');
  @override
  late final GeneratedColumn<int> reps = GeneratedColumn<int>(
    'reps',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<String> rating = GeneratedColumn<String>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _savedAtMeta = const VerificationMeta(
    'savedAt',
  );
  @override
  late final GeneratedColumn<DateTime> savedAt = GeneratedColumn<DateTime>(
    'saved_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _restEndsAtMeta = const VerificationMeta(
    'restEndsAt',
  );
  @override
  late final GeneratedColumn<DateTime> restEndsAt = GeneratedColumn<DateTime>(
    'rest_ends_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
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
    trainingLogId,
    exerciseId,
    position,
    weightGrams,
    reps,
    rating,
    savedAt,
    restEndsAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'training_sets_log';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingSetsLogRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('training_log_id')) {
      context.handle(
        _trainingLogIdMeta,
        trainingLogId.isAcceptableOrUnknown(
          data['training_log_id']!,
          _trainingLogIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_trainingLogIdMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightGramsMeta);
    }
    if (data.containsKey('reps')) {
      context.handle(
        _repsMeta,
        reps.isAcceptableOrUnknown(data['reps']!, _repsMeta),
      );
    } else if (isInserting) {
      context.missing(_repsMeta);
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
    }
    if (data.containsKey('saved_at')) {
      context.handle(
        _savedAtMeta,
        savedAt.isAcceptableOrUnknown(data['saved_at']!, _savedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_savedAtMeta);
    }
    if (data.containsKey('rest_ends_at')) {
      context.handle(
        _restEndsAtMeta,
        restEndsAt.isAcceptableOrUnknown(
          data['rest_ends_at']!,
          _restEndsAtMeta,
        ),
      );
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
  Set<GeneratedColumn> get $primaryKey => {trainingLogId, exerciseId, position};
  @override
  TrainingSetsLogRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingSetsLogRow(
      trainingLogId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}training_log_id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      )!,
      reps: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reps'],
      )!,
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rating'],
      ),
      savedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}saved_at'],
      )!,
      restEndsAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}rest_ends_at'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingSetsLogTable createAlias(String alias) {
    return $TrainingSetsLogTable(attachedDatabase, alias);
  }
}

class TrainingSetsLogRow extends DataClass
    implements Insertable<TrainingSetsLogRow> {
  final String trainingLogId;

  /// An exercise removed from its plan takes its sets with it.
  final String exerciseId;

  /// The place of the set in the exercise, from 0.
  final int position;

  /// 80 kg is 80000.
  final int weightGrams;
  final int reps;

  /// How it felt: `easy`, `right` or `hard`; null until the user says.
  final String? rating;

  /// When the result was saved; the rest after the set starts then.
  final DateTime savedAt;

  /// When the rest after the set ends or ended; null after the last set.
  final DateTime? restEndsAt;
  final DateTime updatedAt;
  const TrainingSetsLogRow({
    required this.trainingLogId,
    required this.exerciseId,
    required this.position,
    required this.weightGrams,
    required this.reps,
    this.rating,
    required this.savedAt,
    this.restEndsAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['training_log_id'] = Variable<String>(trainingLogId);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    map['weight_grams'] = Variable<int>(weightGrams);
    map['reps'] = Variable<int>(reps);
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<String>(rating);
    }
    map['saved_at'] = Variable<DateTime>(savedAt);
    if (!nullToAbsent || restEndsAt != null) {
      map['rest_ends_at'] = Variable<DateTime>(restEndsAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingSetsLogCompanion toCompanion(bool nullToAbsent) {
    return TrainingSetsLogCompanion(
      trainingLogId: Value(trainingLogId),
      exerciseId: Value(exerciseId),
      position: Value(position),
      weightGrams: Value(weightGrams),
      reps: Value(reps),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      savedAt: Value(savedAt),
      restEndsAt: restEndsAt == null && nullToAbsent
          ? const Value.absent()
          : Value(restEndsAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingSetsLogRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingSetsLogRow(
      trainingLogId: serializer.fromJson<String>(json['trainingLogId']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      position: serializer.fromJson<int>(json['position']),
      weightGrams: serializer.fromJson<int>(json['weightGrams']),
      reps: serializer.fromJson<int>(json['reps']),
      rating: serializer.fromJson<String?>(json['rating']),
      savedAt: serializer.fromJson<DateTime>(json['savedAt']),
      restEndsAt: serializer.fromJson<DateTime?>(json['restEndsAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trainingLogId': serializer.toJson<String>(trainingLogId),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'weightGrams': serializer.toJson<int>(weightGrams),
      'reps': serializer.toJson<int>(reps),
      'rating': serializer.toJson<String?>(rating),
      'savedAt': serializer.toJson<DateTime>(savedAt),
      'restEndsAt': serializer.toJson<DateTime?>(restEndsAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingSetsLogRow copyWith({
    String? trainingLogId,
    String? exerciseId,
    int? position,
    int? weightGrams,
    int? reps,
    Value<String?> rating = const Value.absent(),
    DateTime? savedAt,
    Value<DateTime?> restEndsAt = const Value.absent(),
    DateTime? updatedAt,
  }) => TrainingSetsLogRow(
    trainingLogId: trainingLogId ?? this.trainingLogId,
    exerciseId: exerciseId ?? this.exerciseId,
    position: position ?? this.position,
    weightGrams: weightGrams ?? this.weightGrams,
    reps: reps ?? this.reps,
    rating: rating.present ? rating.value : this.rating,
    savedAt: savedAt ?? this.savedAt,
    restEndsAt: restEndsAt.present ? restEndsAt.value : this.restEndsAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrainingSetsLogRow copyWithCompanion(TrainingSetsLogCompanion data) {
    return TrainingSetsLogRow(
      trainingLogId: data.trainingLogId.present
          ? data.trainingLogId.value
          : this.trainingLogId,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      reps: data.reps.present ? data.reps.value : this.reps,
      rating: data.rating.present ? data.rating.value : this.rating,
      savedAt: data.savedAt.present ? data.savedAt.value : this.savedAt,
      restEndsAt: data.restEndsAt.present
          ? data.restEndsAt.value
          : this.restEndsAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingSetsLogRow(')
          ..write('trainingLogId: $trainingLogId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('reps: $reps, ')
          ..write('rating: $rating, ')
          ..write('savedAt: $savedAt, ')
          ..write('restEndsAt: $restEndsAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    trainingLogId,
    exerciseId,
    position,
    weightGrams,
    reps,
    rating,
    savedAt,
    restEndsAt,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingSetsLogRow &&
          other.trainingLogId == this.trainingLogId &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.weightGrams == this.weightGrams &&
          other.reps == this.reps &&
          other.rating == this.rating &&
          other.savedAt == this.savedAt &&
          other.restEndsAt == this.restEndsAt &&
          other.updatedAt == this.updatedAt);
}

class TrainingSetsLogCompanion extends UpdateCompanion<TrainingSetsLogRow> {
  final Value<String> trainingLogId;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<int> weightGrams;
  final Value<int> reps;
  final Value<String?> rating;
  final Value<DateTime> savedAt;
  final Value<DateTime?> restEndsAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingSetsLogCompanion({
    this.trainingLogId = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.reps = const Value.absent(),
    this.rating = const Value.absent(),
    this.savedAt = const Value.absent(),
    this.restEndsAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingSetsLogCompanion.insert({
    required String trainingLogId,
    required String exerciseId,
    required int position,
    required int weightGrams,
    required int reps,
    this.rating = const Value.absent(),
    required DateTime savedAt,
    this.restEndsAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : trainingLogId = Value(trainingLogId),
       exerciseId = Value(exerciseId),
       position = Value(position),
       weightGrams = Value(weightGrams),
       reps = Value(reps),
       savedAt = Value(savedAt);
  static Insertable<TrainingSetsLogRow> custom({
    Expression<String>? trainingLogId,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<int>? weightGrams,
    Expression<int>? reps,
    Expression<String>? rating,
    Expression<DateTime>? savedAt,
    Expression<DateTime>? restEndsAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (trainingLogId != null) 'training_log_id': trainingLogId,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (reps != null) 'reps': reps,
      if (rating != null) 'rating': rating,
      if (savedAt != null) 'saved_at': savedAt,
      if (restEndsAt != null) 'rest_ends_at': restEndsAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingSetsLogCompanion copyWith({
    Value<String>? trainingLogId,
    Value<String>? exerciseId,
    Value<int>? position,
    Value<int>? weightGrams,
    Value<int>? reps,
    Value<String?>? rating,
    Value<DateTime>? savedAt,
    Value<DateTime?>? restEndsAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingSetsLogCompanion(
      trainingLogId: trainingLogId ?? this.trainingLogId,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      weightGrams: weightGrams ?? this.weightGrams,
      reps: reps ?? this.reps,
      rating: rating ?? this.rating,
      savedAt: savedAt ?? this.savedAt,
      restEndsAt: restEndsAt ?? this.restEndsAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (trainingLogId.present) {
      map['training_log_id'] = Variable<String>(trainingLogId.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
    }
    if (reps.present) {
      map['reps'] = Variable<int>(reps.value);
    }
    if (rating.present) {
      map['rating'] = Variable<String>(rating.value);
    }
    if (savedAt.present) {
      map['saved_at'] = Variable<DateTime>(savedAt.value);
    }
    if (restEndsAt.present) {
      map['rest_ends_at'] = Variable<DateTime>(restEndsAt.value);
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
    return (StringBuffer('TrainingSetsLogCompanion(')
          ..write('trainingLogId: $trainingLogId, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('reps: $reps, ')
          ..write('rating: $rating, ')
          ..write('savedAt: $savedAt, ')
          ..write('restEndsAt: $restEndsAt, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ExercisePhotosTable extends ExercisePhotos
    with TableInfo<$ExercisePhotosTable, ExercisePhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ExercisePhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _exerciseIdMeta = const VerificationMeta(
    'exerciseId',
  );
  @override
  late final GeneratedColumn<String> exerciseId = GeneratedColumn<String>(
    'exercise_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES plan_exercises (id) ON DELETE CASCADE',
    ),
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _captionMeta = const VerificationMeta(
    'caption',
  );
  @override
  late final GeneratedColumn<String> caption = GeneratedColumn<String>(
    'caption',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<Uint8List> image = GeneratedColumn<Uint8List>(
    'image',
    aliasedName,
    false,
    type: DriftSqlType.blob,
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
    exerciseId,
    position,
    caption,
    image,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'exercise_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ExercisePhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('exercise_id')) {
      context.handle(
        _exerciseIdMeta,
        exerciseId.isAcceptableOrUnknown(data['exercise_id']!, _exerciseIdMeta),
      );
    } else if (isInserting) {
      context.missing(_exerciseIdMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('caption')) {
      context.handle(
        _captionMeta,
        caption.isAcceptableOrUnknown(data['caption']!, _captionMeta),
      );
    } else if (isInserting) {
      context.missing(_captionMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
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
  ExercisePhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ExercisePhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      exerciseId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}exercise_id'],
      )!,
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      caption: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}caption'],
      )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}image'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ExercisePhotosTable createAlias(String alias) {
    return $ExercisePhotosTable(attachedDatabase, alias);
  }
}

class ExercisePhotoRow extends DataClass
    implements Insertable<ExercisePhotoRow> {
  /// A UUID. A photo swapped for another gets a new id.
  final String id;
  final String exerciseId;

  /// The place in the gallery, from 0.
  final int position;

  /// What the photo shows; empty when not described.
  final String caption;

  /// The picture, usually a JPEG.
  final Uint8List image;
  final DateTime updatedAt;
  const ExercisePhotoRow({
    required this.id,
    required this.exerciseId,
    required this.position,
    required this.caption,
    required this.image,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['exercise_id'] = Variable<String>(exerciseId);
    map['position'] = Variable<int>(position);
    map['caption'] = Variable<String>(caption);
    map['image'] = Variable<Uint8List>(image);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ExercisePhotosCompanion toCompanion(bool nullToAbsent) {
    return ExercisePhotosCompanion(
      id: Value(id),
      exerciseId: Value(exerciseId),
      position: Value(position),
      caption: Value(caption),
      image: Value(image),
      updatedAt: Value(updatedAt),
    );
  }

  factory ExercisePhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ExercisePhotoRow(
      id: serializer.fromJson<String>(json['id']),
      exerciseId: serializer.fromJson<String>(json['exerciseId']),
      position: serializer.fromJson<int>(json['position']),
      caption: serializer.fromJson<String>(json['caption']),
      image: serializer.fromJson<Uint8List>(json['image']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'exerciseId': serializer.toJson<String>(exerciseId),
      'position': serializer.toJson<int>(position),
      'caption': serializer.toJson<String>(caption),
      'image': serializer.toJson<Uint8List>(image),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ExercisePhotoRow copyWith({
    String? id,
    String? exerciseId,
    int? position,
    String? caption,
    Uint8List? image,
    DateTime? updatedAt,
  }) => ExercisePhotoRow(
    id: id ?? this.id,
    exerciseId: exerciseId ?? this.exerciseId,
    position: position ?? this.position,
    caption: caption ?? this.caption,
    image: image ?? this.image,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ExercisePhotoRow copyWithCompanion(ExercisePhotosCompanion data) {
    return ExercisePhotoRow(
      id: data.id.present ? data.id.value : this.id,
      exerciseId: data.exerciseId.present
          ? data.exerciseId.value
          : this.exerciseId,
      position: data.position.present ? data.position.value : this.position,
      caption: data.caption.present ? data.caption.value : this.caption,
      image: data.image.present ? data.image.value : this.image,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ExercisePhotoRow(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('caption: $caption, ')
          ..write('image: $image, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    exerciseId,
    position,
    caption,
    $driftBlobEquality.hash(image),
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ExercisePhotoRow &&
          other.id == this.id &&
          other.exerciseId == this.exerciseId &&
          other.position == this.position &&
          other.caption == this.caption &&
          $driftBlobEquality.equals(other.image, this.image) &&
          other.updatedAt == this.updatedAt);
}

class ExercisePhotosCompanion extends UpdateCompanion<ExercisePhotoRow> {
  final Value<String> id;
  final Value<String> exerciseId;
  final Value<int> position;
  final Value<String> caption;
  final Value<Uint8List> image;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ExercisePhotosCompanion({
    this.id = const Value.absent(),
    this.exerciseId = const Value.absent(),
    this.position = const Value.absent(),
    this.caption = const Value.absent(),
    this.image = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ExercisePhotosCompanion.insert({
    required String id,
    required String exerciseId,
    required int position,
    required String caption,
    required Uint8List image,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       exerciseId = Value(exerciseId),
       position = Value(position),
       caption = Value(caption),
       image = Value(image);
  static Insertable<ExercisePhotoRow> custom({
    Expression<String>? id,
    Expression<String>? exerciseId,
    Expression<int>? position,
    Expression<String>? caption,
    Expression<Uint8List>? image,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (exerciseId != null) 'exercise_id': exerciseId,
      if (position != null) 'position': position,
      if (caption != null) 'caption': caption,
      if (image != null) 'image': image,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ExercisePhotosCompanion copyWith({
    Value<String>? id,
    Value<String>? exerciseId,
    Value<int>? position,
    Value<String>? caption,
    Value<Uint8List>? image,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ExercisePhotosCompanion(
      id: id ?? this.id,
      exerciseId: exerciseId ?? this.exerciseId,
      position: position ?? this.position,
      caption: caption ?? this.caption,
      image: image ?? this.image,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (exerciseId.present) {
      map['exercise_id'] = Variable<String>(exerciseId.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (caption.present) {
      map['caption'] = Variable<String>(caption.value);
    }
    if (image.present) {
      map['image'] = Variable<Uint8List>(image.value);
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
    return (StringBuffer('ExercisePhotosCompanion(')
          ..write('id: $id, ')
          ..write('exerciseId: $exerciseId, ')
          ..write('position: $position, ')
          ..write('caption: $caption, ')
          ..write('image: $image, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $FoodSettingsTable extends FoodSettings
    with TableInfo<$FoodSettingsTable, FoodSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $FoodSettingsTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _caloriesKcalMeta = const VerificationMeta(
    'caloriesKcal',
  );
  @override
  late final GeneratedColumn<int> caloriesKcal = GeneratedColumn<int>(
    'calories_kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGramsMeta = const VerificationMeta(
    'proteinGrams',
  );
  @override
  late final GeneratedColumn<int> proteinGrams = GeneratedColumn<int>(
    'protein_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsGramsMeta = const VerificationMeta(
    'carbsGrams',
  );
  @override
  late final GeneratedColumn<int> carbsGrams = GeneratedColumn<int>(
    'carbs_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGramsMeta = const VerificationMeta(
    'fatGrams',
  );
  @override
  late final GeneratedColumn<int> fatGrams = GeneratedColumn<int>(
    'fat_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waterGlassesMeta = const VerificationMeta(
    'waterGlasses',
  );
  @override
  late final GeneratedColumn<int> waterGlasses = GeneratedColumn<int>(
    'water_glasses',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _glassMlMeta = const VerificationMeta(
    'glassMl',
  );
  @override
  late final GeneratedColumn<int> glassMl = GeneratedColumn<int>(
    'glass_ml',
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
    caloriesKcal,
    proteinGrams,
    carbsGrams,
    fatGrams,
    waterGlasses,
    glassMl,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'food_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<FoodSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('calories_kcal')) {
      context.handle(
        _caloriesKcalMeta,
        caloriesKcal.isAcceptableOrUnknown(
          data['calories_kcal']!,
          _caloriesKcalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caloriesKcalMeta);
    }
    if (data.containsKey('protein_grams')) {
      context.handle(
        _proteinGramsMeta,
        proteinGrams.isAcceptableOrUnknown(
          data['protein_grams']!,
          _proteinGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proteinGramsMeta);
    }
    if (data.containsKey('carbs_grams')) {
      context.handle(
        _carbsGramsMeta,
        carbsGrams.isAcceptableOrUnknown(data['carbs_grams']!, _carbsGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_carbsGramsMeta);
    }
    if (data.containsKey('fat_grams')) {
      context.handle(
        _fatGramsMeta,
        fatGrams.isAcceptableOrUnknown(data['fat_grams']!, _fatGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGramsMeta);
    }
    if (data.containsKey('water_glasses')) {
      context.handle(
        _waterGlassesMeta,
        waterGlasses.isAcceptableOrUnknown(
          data['water_glasses']!,
          _waterGlassesMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waterGlassesMeta);
    }
    if (data.containsKey('glass_ml')) {
      context.handle(
        _glassMlMeta,
        glassMl.isAcceptableOrUnknown(data['glass_ml']!, _glassMlMeta),
      );
    } else if (isInserting) {
      context.missing(_glassMlMeta);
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
  FoodSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return FoodSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      caloriesKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calories_kcal'],
      )!,
      proteinGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_grams'],
      )!,
      carbsGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_grams'],
      )!,
      fatGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_grams'],
      )!,
      waterGlasses: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}water_glasses'],
      )!,
      glassMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}glass_ml'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $FoodSettingsTable createAlias(String alias) {
    return $FoodSettingsTable(attachedDatabase, alias);
  }
}

class FoodSettingsRow extends DataClass implements Insertable<FoodSettingsRow> {
  /// Always 1: the app has one set of food settings.
  final int id;
  final int caloriesKcal;
  final int proteinGrams;
  final int carbsGrams;
  final int fatGrams;

  /// How many glasses of water a day.
  final int waterGlasses;

  /// How much one glass holds.
  final int glassMl;
  final DateTime updatedAt;
  const FoodSettingsRow({
    required this.id,
    required this.caloriesKcal,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.waterGlasses,
    required this.glassMl,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['calories_kcal'] = Variable<int>(caloriesKcal);
    map['protein_grams'] = Variable<int>(proteinGrams);
    map['carbs_grams'] = Variable<int>(carbsGrams);
    map['fat_grams'] = Variable<int>(fatGrams);
    map['water_glasses'] = Variable<int>(waterGlasses);
    map['glass_ml'] = Variable<int>(glassMl);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  FoodSettingsCompanion toCompanion(bool nullToAbsent) {
    return FoodSettingsCompanion(
      id: Value(id),
      caloriesKcal: Value(caloriesKcal),
      proteinGrams: Value(proteinGrams),
      carbsGrams: Value(carbsGrams),
      fatGrams: Value(fatGrams),
      waterGlasses: Value(waterGlasses),
      glassMl: Value(glassMl),
      updatedAt: Value(updatedAt),
    );
  }

  factory FoodSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return FoodSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      caloriesKcal: serializer.fromJson<int>(json['caloriesKcal']),
      proteinGrams: serializer.fromJson<int>(json['proteinGrams']),
      carbsGrams: serializer.fromJson<int>(json['carbsGrams']),
      fatGrams: serializer.fromJson<int>(json['fatGrams']),
      waterGlasses: serializer.fromJson<int>(json['waterGlasses']),
      glassMl: serializer.fromJson<int>(json['glassMl']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'caloriesKcal': serializer.toJson<int>(caloriesKcal),
      'proteinGrams': serializer.toJson<int>(proteinGrams),
      'carbsGrams': serializer.toJson<int>(carbsGrams),
      'fatGrams': serializer.toJson<int>(fatGrams),
      'waterGlasses': serializer.toJson<int>(waterGlasses),
      'glassMl': serializer.toJson<int>(glassMl),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  FoodSettingsRow copyWith({
    int? id,
    int? caloriesKcal,
    int? proteinGrams,
    int? carbsGrams,
    int? fatGrams,
    int? waterGlasses,
    int? glassMl,
    DateTime? updatedAt,
  }) => FoodSettingsRow(
    id: id ?? this.id,
    caloriesKcal: caloriesKcal ?? this.caloriesKcal,
    proteinGrams: proteinGrams ?? this.proteinGrams,
    carbsGrams: carbsGrams ?? this.carbsGrams,
    fatGrams: fatGrams ?? this.fatGrams,
    waterGlasses: waterGlasses ?? this.waterGlasses,
    glassMl: glassMl ?? this.glassMl,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  FoodSettingsRow copyWithCompanion(FoodSettingsCompanion data) {
    return FoodSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      caloriesKcal: data.caloriesKcal.present
          ? data.caloriesKcal.value
          : this.caloriesKcal,
      proteinGrams: data.proteinGrams.present
          ? data.proteinGrams.value
          : this.proteinGrams,
      carbsGrams: data.carbsGrams.present
          ? data.carbsGrams.value
          : this.carbsGrams,
      fatGrams: data.fatGrams.present ? data.fatGrams.value : this.fatGrams,
      waterGlasses: data.waterGlasses.present
          ? data.waterGlasses.value
          : this.waterGlasses,
      glassMl: data.glassMl.present ? data.glassMl.value : this.glassMl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('FoodSettingsRow(')
          ..write('id: $id, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinGrams: $proteinGrams, ')
          ..write('carbsGrams: $carbsGrams, ')
          ..write('fatGrams: $fatGrams, ')
          ..write('waterGlasses: $waterGlasses, ')
          ..write('glassMl: $glassMl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    caloriesKcal,
    proteinGrams,
    carbsGrams,
    fatGrams,
    waterGlasses,
    glassMl,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is FoodSettingsRow &&
          other.id == this.id &&
          other.caloriesKcal == this.caloriesKcal &&
          other.proteinGrams == this.proteinGrams &&
          other.carbsGrams == this.carbsGrams &&
          other.fatGrams == this.fatGrams &&
          other.waterGlasses == this.waterGlasses &&
          other.glassMl == this.glassMl &&
          other.updatedAt == this.updatedAt);
}

class FoodSettingsCompanion extends UpdateCompanion<FoodSettingsRow> {
  final Value<int> id;
  final Value<int> caloriesKcal;
  final Value<int> proteinGrams;
  final Value<int> carbsGrams;
  final Value<int> fatGrams;
  final Value<int> waterGlasses;
  final Value<int> glassMl;
  final Value<DateTime> updatedAt;
  const FoodSettingsCompanion({
    this.id = const Value.absent(),
    this.caloriesKcal = const Value.absent(),
    this.proteinGrams = const Value.absent(),
    this.carbsGrams = const Value.absent(),
    this.fatGrams = const Value.absent(),
    this.waterGlasses = const Value.absent(),
    this.glassMl = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  FoodSettingsCompanion.insert({
    this.id = const Value.absent(),
    required int caloriesKcal,
    required int proteinGrams,
    required int carbsGrams,
    required int fatGrams,
    required int waterGlasses,
    required int glassMl,
    this.updatedAt = const Value.absent(),
  }) : caloriesKcal = Value(caloriesKcal),
       proteinGrams = Value(proteinGrams),
       carbsGrams = Value(carbsGrams),
       fatGrams = Value(fatGrams),
       waterGlasses = Value(waterGlasses),
       glassMl = Value(glassMl);
  static Insertable<FoodSettingsRow> custom({
    Expression<int>? id,
    Expression<int>? caloriesKcal,
    Expression<int>? proteinGrams,
    Expression<int>? carbsGrams,
    Expression<int>? fatGrams,
    Expression<int>? waterGlasses,
    Expression<int>? glassMl,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (caloriesKcal != null) 'calories_kcal': caloriesKcal,
      if (proteinGrams != null) 'protein_grams': proteinGrams,
      if (carbsGrams != null) 'carbs_grams': carbsGrams,
      if (fatGrams != null) 'fat_grams': fatGrams,
      if (waterGlasses != null) 'water_glasses': waterGlasses,
      if (glassMl != null) 'glass_ml': glassMl,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  FoodSettingsCompanion copyWith({
    Value<int>? id,
    Value<int>? caloriesKcal,
    Value<int>? proteinGrams,
    Value<int>? carbsGrams,
    Value<int>? fatGrams,
    Value<int>? waterGlasses,
    Value<int>? glassMl,
    Value<DateTime>? updatedAt,
  }) {
    return FoodSettingsCompanion(
      id: id ?? this.id,
      caloriesKcal: caloriesKcal ?? this.caloriesKcal,
      proteinGrams: proteinGrams ?? this.proteinGrams,
      carbsGrams: carbsGrams ?? this.carbsGrams,
      fatGrams: fatGrams ?? this.fatGrams,
      waterGlasses: waterGlasses ?? this.waterGlasses,
      glassMl: glassMl ?? this.glassMl,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (caloriesKcal.present) {
      map['calories_kcal'] = Variable<int>(caloriesKcal.value);
    }
    if (proteinGrams.present) {
      map['protein_grams'] = Variable<int>(proteinGrams.value);
    }
    if (carbsGrams.present) {
      map['carbs_grams'] = Variable<int>(carbsGrams.value);
    }
    if (fatGrams.present) {
      map['fat_grams'] = Variable<int>(fatGrams.value);
    }
    if (waterGlasses.present) {
      map['water_glasses'] = Variable<int>(waterGlasses.value);
    }
    if (glassMl.present) {
      map['glass_ml'] = Variable<int>(glassMl.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('FoodSettingsCompanion(')
          ..write('id: $id, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinGrams: $proteinGrams, ')
          ..write('carbsGrams: $carbsGrams, ')
          ..write('fatGrams: $fatGrams, ')
          ..write('waterGlasses: $waterGlasses, ')
          ..write('glassMl: $glassMl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $SupplementsTable extends Supplements
    with TableInfo<$SupplementsTable, SupplementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplementsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _nameMeta = const VerificationMeta('name');
  @override
  late final GeneratedColumn<String> name = GeneratedColumn<String>(
    'name',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _doseMeta = const VerificationMeta('dose');
  @override
  late final GeneratedColumn<String> dose = GeneratedColumn<String>(
    'dose',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _shapeMeta = const VerificationMeta('shape');
  @override
  late final GeneratedColumn<String> shape = GeneratedColumn<String>(
    'shape',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _colorMeta = const VerificationMeta('color');
  @override
  late final GeneratedColumn<String> color = GeneratedColumn<String>(
    'color',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _reminderMinuteOfDayMeta =
      const VerificationMeta('reminderMinuteOfDay');
  @override
  late final GeneratedColumn<int> reminderMinuteOfDay = GeneratedColumn<int>(
    'reminder_minute_of_day',
    aliasedName,
    true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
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
    name,
    dose,
    shape,
    color,
    reminderMinuteOfDay,
    position,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplements';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('name')) {
      context.handle(
        _nameMeta,
        name.isAcceptableOrUnknown(data['name']!, _nameMeta),
      );
    } else if (isInserting) {
      context.missing(_nameMeta);
    }
    if (data.containsKey('dose')) {
      context.handle(
        _doseMeta,
        dose.isAcceptableOrUnknown(data['dose']!, _doseMeta),
      );
    } else if (isInserting) {
      context.missing(_doseMeta);
    }
    if (data.containsKey('shape')) {
      context.handle(
        _shapeMeta,
        shape.isAcceptableOrUnknown(data['shape']!, _shapeMeta),
      );
    } else if (isInserting) {
      context.missing(_shapeMeta);
    }
    if (data.containsKey('color')) {
      context.handle(
        _colorMeta,
        color.isAcceptableOrUnknown(data['color']!, _colorMeta),
      );
    } else if (isInserting) {
      context.missing(_colorMeta);
    }
    if (data.containsKey('reminder_minute_of_day')) {
      context.handle(
        _reminderMinuteOfDayMeta,
        reminderMinuteOfDay.isAcceptableOrUnknown(
          data['reminder_minute_of_day']!,
          _reminderMinuteOfDayMeta,
        ),
      );
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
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
  SupplementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplementRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      name: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}name'],
      )!,
      dose: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}dose'],
      )!,
      shape: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}shape'],
      )!,
      color: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}color'],
      )!,
      reminderMinuteOfDay: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}reminder_minute_of_day'],
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SupplementsTable createAlias(String alias) {
    return $SupplementsTable(attachedDatabase, alias);
  }
}

class SupplementRow extends DataClass implements Insertable<SupplementRow> {
  /// A UUID made in the app.
  final String id;
  final String name;

  /// As the user wrote it, e.g. "5 g" or "1 kapsułka".
  final String dose;

  /// The name of the shape the supplement is drawn in, e.g. `scoop`.
  final String shape;

  /// The name of the colour the supplement is drawn in, e.g. `violet`.
  final String color;

  /// The time of the daily reminder; null without one.
  final int? reminderMinuteOfDay;

  /// The place on the list, counted from 0.
  final int position;
  final DateTime updatedAt;
  const SupplementRow({
    required this.id,
    required this.name,
    required this.dose,
    required this.shape,
    required this.color,
    this.reminderMinuteOfDay,
    required this.position,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['name'] = Variable<String>(name);
    map['dose'] = Variable<String>(dose);
    map['shape'] = Variable<String>(shape);
    map['color'] = Variable<String>(color);
    if (!nullToAbsent || reminderMinuteOfDay != null) {
      map['reminder_minute_of_day'] = Variable<int>(reminderMinuteOfDay);
    }
    map['position'] = Variable<int>(position);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SupplementsCompanion toCompanion(bool nullToAbsent) {
    return SupplementsCompanion(
      id: Value(id),
      name: Value(name),
      dose: Value(dose),
      shape: Value(shape),
      color: Value(color),
      reminderMinuteOfDay: reminderMinuteOfDay == null && nullToAbsent
          ? const Value.absent()
          : Value(reminderMinuteOfDay),
      position: Value(position),
      updatedAt: Value(updatedAt),
    );
  }

  factory SupplementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplementRow(
      id: serializer.fromJson<String>(json['id']),
      name: serializer.fromJson<String>(json['name']),
      dose: serializer.fromJson<String>(json['dose']),
      shape: serializer.fromJson<String>(json['shape']),
      color: serializer.fromJson<String>(json['color']),
      reminderMinuteOfDay: serializer.fromJson<int?>(
        json['reminderMinuteOfDay'],
      ),
      position: serializer.fromJson<int>(json['position']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'name': serializer.toJson<String>(name),
      'dose': serializer.toJson<String>(dose),
      'shape': serializer.toJson<String>(shape),
      'color': serializer.toJson<String>(color),
      'reminderMinuteOfDay': serializer.toJson<int?>(reminderMinuteOfDay),
      'position': serializer.toJson<int>(position),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SupplementRow copyWith({
    String? id,
    String? name,
    String? dose,
    String? shape,
    String? color,
    Value<int?> reminderMinuteOfDay = const Value.absent(),
    int? position,
    DateTime? updatedAt,
  }) => SupplementRow(
    id: id ?? this.id,
    name: name ?? this.name,
    dose: dose ?? this.dose,
    shape: shape ?? this.shape,
    color: color ?? this.color,
    reminderMinuteOfDay: reminderMinuteOfDay.present
        ? reminderMinuteOfDay.value
        : this.reminderMinuteOfDay,
    position: position ?? this.position,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SupplementRow copyWithCompanion(SupplementsCompanion data) {
    return SupplementRow(
      id: data.id.present ? data.id.value : this.id,
      name: data.name.present ? data.name.value : this.name,
      dose: data.dose.present ? data.dose.value : this.dose,
      shape: data.shape.present ? data.shape.value : this.shape,
      color: data.color.present ? data.color.value : this.color,
      reminderMinuteOfDay: data.reminderMinuteOfDay.present
          ? data.reminderMinuteOfDay.value
          : this.reminderMinuteOfDay,
      position: data.position.present ? data.position.value : this.position,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplementRow(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('shape: $shape, ')
          ..write('color: $color, ')
          ..write('reminderMinuteOfDay: $reminderMinuteOfDay, ')
          ..write('position: $position, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    name,
    dose,
    shape,
    color,
    reminderMinuteOfDay,
    position,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplementRow &&
          other.id == this.id &&
          other.name == this.name &&
          other.dose == this.dose &&
          other.shape == this.shape &&
          other.color == this.color &&
          other.reminderMinuteOfDay == this.reminderMinuteOfDay &&
          other.position == this.position &&
          other.updatedAt == this.updatedAt);
}

class SupplementsCompanion extends UpdateCompanion<SupplementRow> {
  final Value<String> id;
  final Value<String> name;
  final Value<String> dose;
  final Value<String> shape;
  final Value<String> color;
  final Value<int?> reminderMinuteOfDay;
  final Value<int> position;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SupplementsCompanion({
    this.id = const Value.absent(),
    this.name = const Value.absent(),
    this.dose = const Value.absent(),
    this.shape = const Value.absent(),
    this.color = const Value.absent(),
    this.reminderMinuteOfDay = const Value.absent(),
    this.position = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SupplementsCompanion.insert({
    required String id,
    required String name,
    required String dose,
    required String shape,
    required String color,
    this.reminderMinuteOfDay = const Value.absent(),
    required int position,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       name = Value(name),
       dose = Value(dose),
       shape = Value(shape),
       color = Value(color),
       position = Value(position);
  static Insertable<SupplementRow> custom({
    Expression<String>? id,
    Expression<String>? name,
    Expression<String>? dose,
    Expression<String>? shape,
    Expression<String>? color,
    Expression<int>? reminderMinuteOfDay,
    Expression<int>? position,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (name != null) 'name': name,
      if (dose != null) 'dose': dose,
      if (shape != null) 'shape': shape,
      if (color != null) 'color': color,
      if (reminderMinuteOfDay != null)
        'reminder_minute_of_day': reminderMinuteOfDay,
      if (position != null) 'position': position,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SupplementsCompanion copyWith({
    Value<String>? id,
    Value<String>? name,
    Value<String>? dose,
    Value<String>? shape,
    Value<String>? color,
    Value<int?>? reminderMinuteOfDay,
    Value<int>? position,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SupplementsCompanion(
      id: id ?? this.id,
      name: name ?? this.name,
      dose: dose ?? this.dose,
      shape: shape ?? this.shape,
      color: color ?? this.color,
      reminderMinuteOfDay: reminderMinuteOfDay ?? this.reminderMinuteOfDay,
      position: position ?? this.position,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (name.present) {
      map['name'] = Variable<String>(name.value);
    }
    if (dose.present) {
      map['dose'] = Variable<String>(dose.value);
    }
    if (shape.present) {
      map['shape'] = Variable<String>(shape.value);
    }
    if (color.present) {
      map['color'] = Variable<String>(color.value);
    }
    if (reminderMinuteOfDay.present) {
      map['reminder_minute_of_day'] = Variable<int>(reminderMinuteOfDay.value);
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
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
    return (StringBuffer('SupplementsCompanion(')
          ..write('id: $id, ')
          ..write('name: $name, ')
          ..write('dose: $dose, ')
          ..write('shape: $shape, ')
          ..write('color: $color, ')
          ..write('reminderMinuteOfDay: $reminderMinuteOfDay, ')
          ..write('position: $position, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SupplementIntakesTable extends SupplementIntakes
    with TableInfo<$SupplementIntakesTable, SupplementIntakeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SupplementIntakesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _supplementIdMeta = const VerificationMeta(
    'supplementId',
  );
  @override
  late final GeneratedColumn<String> supplementId = GeneratedColumn<String>(
    'supplement_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'REFERENCES supplements (id) ON DELETE CASCADE',
    ),
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> takenDate =
      GeneratedColumn<String>(
        'taken_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($SupplementIntakesTable.$convertertakenDate);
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
  List<GeneratedColumn> get $columns => [supplementId, takenDate, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'supplement_intakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SupplementIntakeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('supplement_id')) {
      context.handle(
        _supplementIdMeta,
        supplementId.isAcceptableOrUnknown(
          data['supplement_id']!,
          _supplementIdMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_supplementIdMeta);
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
  Set<GeneratedColumn> get $primaryKey => {supplementId, takenDate};
  @override
  SupplementIntakeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SupplementIntakeRow(
      supplementId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}supplement_id'],
      )!,
      takenDate: $SupplementIntakesTable.$convertertakenDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}taken_date'],
        )!,
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $SupplementIntakesTable createAlias(String alias) {
    return $SupplementIntakesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertertakenDate =
      const CalendarDateConverter();
}

class SupplementIntakeRow extends DataClass
    implements Insertable<SupplementIntakeRow> {
  final String supplementId;

  /// The day it was taken.
  final DateTime takenDate;
  final DateTime updatedAt;
  const SupplementIntakeRow({
    required this.supplementId,
    required this.takenDate,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['supplement_id'] = Variable<String>(supplementId);
    {
      map['taken_date'] = Variable<String>(
        $SupplementIntakesTable.$convertertakenDate.toSql(takenDate),
      );
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  SupplementIntakesCompanion toCompanion(bool nullToAbsent) {
    return SupplementIntakesCompanion(
      supplementId: Value(supplementId),
      takenDate: Value(takenDate),
      updatedAt: Value(updatedAt),
    );
  }

  factory SupplementIntakeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SupplementIntakeRow(
      supplementId: serializer.fromJson<String>(json['supplementId']),
      takenDate: serializer.fromJson<DateTime>(json['takenDate']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'supplementId': serializer.toJson<String>(supplementId),
      'takenDate': serializer.toJson<DateTime>(takenDate),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  SupplementIntakeRow copyWith({
    String? supplementId,
    DateTime? takenDate,
    DateTime? updatedAt,
  }) => SupplementIntakeRow(
    supplementId: supplementId ?? this.supplementId,
    takenDate: takenDate ?? this.takenDate,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  SupplementIntakeRow copyWithCompanion(SupplementIntakesCompanion data) {
    return SupplementIntakeRow(
      supplementId: data.supplementId.present
          ? data.supplementId.value
          : this.supplementId,
      takenDate: data.takenDate.present ? data.takenDate.value : this.takenDate,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SupplementIntakeRow(')
          ..write('supplementId: $supplementId, ')
          ..write('takenDate: $takenDate, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(supplementId, takenDate, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SupplementIntakeRow &&
          other.supplementId == this.supplementId &&
          other.takenDate == this.takenDate &&
          other.updatedAt == this.updatedAt);
}

class SupplementIntakesCompanion extends UpdateCompanion<SupplementIntakeRow> {
  final Value<String> supplementId;
  final Value<DateTime> takenDate;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const SupplementIntakesCompanion({
    this.supplementId = const Value.absent(),
    this.takenDate = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  SupplementIntakesCompanion.insert({
    required String supplementId,
    required DateTime takenDate,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : supplementId = Value(supplementId),
       takenDate = Value(takenDate);
  static Insertable<SupplementIntakeRow> custom({
    Expression<String>? supplementId,
    Expression<String>? takenDate,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (supplementId != null) 'supplement_id': supplementId,
      if (takenDate != null) 'taken_date': takenDate,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  SupplementIntakesCompanion copyWith({
    Value<String>? supplementId,
    Value<DateTime>? takenDate,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return SupplementIntakesCompanion(
      supplementId: supplementId ?? this.supplementId,
      takenDate: takenDate ?? this.takenDate,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (supplementId.present) {
      map['supplement_id'] = Variable<String>(supplementId.value);
    }
    if (takenDate.present) {
      map['taken_date'] = Variable<String>(
        $SupplementIntakesTable.$convertertakenDate.toSql(takenDate.value),
      );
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
    return (StringBuffer('SupplementIntakesCompanion(')
          ..write('supplementId: $supplementId, ')
          ..write('takenDate: $takenDate, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $WaterIntakesTable extends WaterIntakes
    with TableInfo<$WaterIntakesTable, WaterIntakeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WaterIntakesTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> intakeDate =
      GeneratedColumn<String>(
        'intake_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($WaterIntakesTable.$converterintakeDate);
  static const VerificationMeta _drunkMlMeta = const VerificationMeta(
    'drunkMl',
  );
  @override
  late final GeneratedColumn<int> drunkMl = GeneratedColumn<int>(
    'drunk_ml',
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
  List<GeneratedColumn> get $columns => [intakeDate, drunkMl, updatedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'water_intakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<WaterIntakeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('drunk_ml')) {
      context.handle(
        _drunkMlMeta,
        drunkMl.isAcceptableOrUnknown(data['drunk_ml']!, _drunkMlMeta),
      );
    } else if (isInserting) {
      context.missing(_drunkMlMeta);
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
  Set<GeneratedColumn> get $primaryKey => {intakeDate};
  @override
  WaterIntakeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WaterIntakeRow(
      intakeDate: $WaterIntakesTable.$converterintakeDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}intake_date'],
        )!,
      ),
      drunkMl: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}drunk_ml'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WaterIntakesTable createAlias(String alias) {
    return $WaterIntakesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterintakeDate =
      const CalendarDateConverter();
}

class WaterIntakeRow extends DataClass implements Insertable<WaterIntakeRow> {
  final DateTime intakeDate;
  final int drunkMl;
  final DateTime updatedAt;
  const WaterIntakeRow({
    required this.intakeDate,
    required this.drunkMl,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['intake_date'] = Variable<String>(
        $WaterIntakesTable.$converterintakeDate.toSql(intakeDate),
      );
    }
    map['drunk_ml'] = Variable<int>(drunkMl);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WaterIntakesCompanion toCompanion(bool nullToAbsent) {
    return WaterIntakesCompanion(
      intakeDate: Value(intakeDate),
      drunkMl: Value(drunkMl),
      updatedAt: Value(updatedAt),
    );
  }

  factory WaterIntakeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WaterIntakeRow(
      intakeDate: serializer.fromJson<DateTime>(json['intakeDate']),
      drunkMl: serializer.fromJson<int>(json['drunkMl']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'intakeDate': serializer.toJson<DateTime>(intakeDate),
      'drunkMl': serializer.toJson<int>(drunkMl),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WaterIntakeRow copyWith({
    DateTime? intakeDate,
    int? drunkMl,
    DateTime? updatedAt,
  }) => WaterIntakeRow(
    intakeDate: intakeDate ?? this.intakeDate,
    drunkMl: drunkMl ?? this.drunkMl,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WaterIntakeRow copyWithCompanion(WaterIntakesCompanion data) {
    return WaterIntakeRow(
      intakeDate: data.intakeDate.present
          ? data.intakeDate.value
          : this.intakeDate,
      drunkMl: data.drunkMl.present ? data.drunkMl.value : this.drunkMl,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WaterIntakeRow(')
          ..write('intakeDate: $intakeDate, ')
          ..write('drunkMl: $drunkMl, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(intakeDate, drunkMl, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WaterIntakeRow &&
          other.intakeDate == this.intakeDate &&
          other.drunkMl == this.drunkMl &&
          other.updatedAt == this.updatedAt);
}

class WaterIntakesCompanion extends UpdateCompanion<WaterIntakeRow> {
  final Value<DateTime> intakeDate;
  final Value<int> drunkMl;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WaterIntakesCompanion({
    this.intakeDate = const Value.absent(),
    this.drunkMl = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WaterIntakesCompanion.insert({
    required DateTime intakeDate,
    required int drunkMl,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : intakeDate = Value(intakeDate),
       drunkMl = Value(drunkMl);
  static Insertable<WaterIntakeRow> custom({
    Expression<String>? intakeDate,
    Expression<int>? drunkMl,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (intakeDate != null) 'intake_date': intakeDate,
      if (drunkMl != null) 'drunk_ml': drunkMl,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WaterIntakesCompanion copyWith({
    Value<DateTime>? intakeDate,
    Value<int>? drunkMl,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return WaterIntakesCompanion(
      intakeDate: intakeDate ?? this.intakeDate,
      drunkMl: drunkMl ?? this.drunkMl,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (intakeDate.present) {
      map['intake_date'] = Variable<String>(
        $WaterIntakesTable.$converterintakeDate.toSql(intakeDate.value),
      );
    }
    if (drunkMl.present) {
      map['drunk_ml'] = Variable<int>(drunkMl.value);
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
    return (StringBuffer('WaterIntakesCompanion(')
          ..write('intakeDate: $intakeDate, ')
          ..write('drunkMl: $drunkMl, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NutritionIntakesTable extends NutritionIntakes
    with TableInfo<$NutritionIntakesTable, NutritionIntakeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NutritionIntakesTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> intakeDate =
      GeneratedColumn<String>(
        'intake_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($NutritionIntakesTable.$converterintakeDate);
  static const VerificationMeta _caloriesKcalMeta = const VerificationMeta(
    'caloriesKcal',
  );
  @override
  late final GeneratedColumn<int> caloriesKcal = GeneratedColumn<int>(
    'calories_kcal',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _proteinGramsMeta = const VerificationMeta(
    'proteinGrams',
  );
  @override
  late final GeneratedColumn<int> proteinGrams = GeneratedColumn<int>(
    'protein_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _carbsGramsMeta = const VerificationMeta(
    'carbsGrams',
  );
  @override
  late final GeneratedColumn<int> carbsGrams = GeneratedColumn<int>(
    'carbs_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _fatGramsMeta = const VerificationMeta(
    'fatGrams',
  );
  @override
  late final GeneratedColumn<int> fatGrams = GeneratedColumn<int>(
    'fat_grams',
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
    intakeDate,
    caloriesKcal,
    proteinGrams,
    carbsGrams,
    fatGrams,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nutrition_intakes';
  @override
  VerificationContext validateIntegrity(
    Insertable<NutritionIntakeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('calories_kcal')) {
      context.handle(
        _caloriesKcalMeta,
        caloriesKcal.isAcceptableOrUnknown(
          data['calories_kcal']!,
          _caloriesKcalMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_caloriesKcalMeta);
    }
    if (data.containsKey('protein_grams')) {
      context.handle(
        _proteinGramsMeta,
        proteinGrams.isAcceptableOrUnknown(
          data['protein_grams']!,
          _proteinGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_proteinGramsMeta);
    }
    if (data.containsKey('carbs_grams')) {
      context.handle(
        _carbsGramsMeta,
        carbsGrams.isAcceptableOrUnknown(data['carbs_grams']!, _carbsGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_carbsGramsMeta);
    }
    if (data.containsKey('fat_grams')) {
      context.handle(
        _fatGramsMeta,
        fatGrams.isAcceptableOrUnknown(data['fat_grams']!, _fatGramsMeta),
      );
    } else if (isInserting) {
      context.missing(_fatGramsMeta);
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
  Set<GeneratedColumn> get $primaryKey => {intakeDate};
  @override
  NutritionIntakeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NutritionIntakeRow(
      intakeDate: $NutritionIntakesTable.$converterintakeDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}intake_date'],
        )!,
      ),
      caloriesKcal: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}calories_kcal'],
      )!,
      proteinGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}protein_grams'],
      )!,
      carbsGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}carbs_grams'],
      )!,
      fatGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}fat_grams'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NutritionIntakesTable createAlias(String alias) {
    return $NutritionIntakesTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterintakeDate =
      const CalendarDateConverter();
}

class NutritionIntakeRow extends DataClass
    implements Insertable<NutritionIntakeRow> {
  final DateTime intakeDate;
  final int caloriesKcal;
  final int proteinGrams;
  final int carbsGrams;
  final int fatGrams;
  final DateTime updatedAt;
  const NutritionIntakeRow({
    required this.intakeDate,
    required this.caloriesKcal,
    required this.proteinGrams,
    required this.carbsGrams,
    required this.fatGrams,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['intake_date'] = Variable<String>(
        $NutritionIntakesTable.$converterintakeDate.toSql(intakeDate),
      );
    }
    map['calories_kcal'] = Variable<int>(caloriesKcal);
    map['protein_grams'] = Variable<int>(proteinGrams);
    map['carbs_grams'] = Variable<int>(carbsGrams);
    map['fat_grams'] = Variable<int>(fatGrams);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NutritionIntakesCompanion toCompanion(bool nullToAbsent) {
    return NutritionIntakesCompanion(
      intakeDate: Value(intakeDate),
      caloriesKcal: Value(caloriesKcal),
      proteinGrams: Value(proteinGrams),
      carbsGrams: Value(carbsGrams),
      fatGrams: Value(fatGrams),
      updatedAt: Value(updatedAt),
    );
  }

  factory NutritionIntakeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NutritionIntakeRow(
      intakeDate: serializer.fromJson<DateTime>(json['intakeDate']),
      caloriesKcal: serializer.fromJson<int>(json['caloriesKcal']),
      proteinGrams: serializer.fromJson<int>(json['proteinGrams']),
      carbsGrams: serializer.fromJson<int>(json['carbsGrams']),
      fatGrams: serializer.fromJson<int>(json['fatGrams']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'intakeDate': serializer.toJson<DateTime>(intakeDate),
      'caloriesKcal': serializer.toJson<int>(caloriesKcal),
      'proteinGrams': serializer.toJson<int>(proteinGrams),
      'carbsGrams': serializer.toJson<int>(carbsGrams),
      'fatGrams': serializer.toJson<int>(fatGrams),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NutritionIntakeRow copyWith({
    DateTime? intakeDate,
    int? caloriesKcal,
    int? proteinGrams,
    int? carbsGrams,
    int? fatGrams,
    DateTime? updatedAt,
  }) => NutritionIntakeRow(
    intakeDate: intakeDate ?? this.intakeDate,
    caloriesKcal: caloriesKcal ?? this.caloriesKcal,
    proteinGrams: proteinGrams ?? this.proteinGrams,
    carbsGrams: carbsGrams ?? this.carbsGrams,
    fatGrams: fatGrams ?? this.fatGrams,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NutritionIntakeRow copyWithCompanion(NutritionIntakesCompanion data) {
    return NutritionIntakeRow(
      intakeDate: data.intakeDate.present
          ? data.intakeDate.value
          : this.intakeDate,
      caloriesKcal: data.caloriesKcal.present
          ? data.caloriesKcal.value
          : this.caloriesKcal,
      proteinGrams: data.proteinGrams.present
          ? data.proteinGrams.value
          : this.proteinGrams,
      carbsGrams: data.carbsGrams.present
          ? data.carbsGrams.value
          : this.carbsGrams,
      fatGrams: data.fatGrams.present ? data.fatGrams.value : this.fatGrams,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NutritionIntakeRow(')
          ..write('intakeDate: $intakeDate, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinGrams: $proteinGrams, ')
          ..write('carbsGrams: $carbsGrams, ')
          ..write('fatGrams: $fatGrams, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    intakeDate,
    caloriesKcal,
    proteinGrams,
    carbsGrams,
    fatGrams,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NutritionIntakeRow &&
          other.intakeDate == this.intakeDate &&
          other.caloriesKcal == this.caloriesKcal &&
          other.proteinGrams == this.proteinGrams &&
          other.carbsGrams == this.carbsGrams &&
          other.fatGrams == this.fatGrams &&
          other.updatedAt == this.updatedAt);
}

class NutritionIntakesCompanion extends UpdateCompanion<NutritionIntakeRow> {
  final Value<DateTime> intakeDate;
  final Value<int> caloriesKcal;
  final Value<int> proteinGrams;
  final Value<int> carbsGrams;
  final Value<int> fatGrams;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NutritionIntakesCompanion({
    this.intakeDate = const Value.absent(),
    this.caloriesKcal = const Value.absent(),
    this.proteinGrams = const Value.absent(),
    this.carbsGrams = const Value.absent(),
    this.fatGrams = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NutritionIntakesCompanion.insert({
    required DateTime intakeDate,
    required int caloriesKcal,
    required int proteinGrams,
    required int carbsGrams,
    required int fatGrams,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : intakeDate = Value(intakeDate),
       caloriesKcal = Value(caloriesKcal),
       proteinGrams = Value(proteinGrams),
       carbsGrams = Value(carbsGrams),
       fatGrams = Value(fatGrams);
  static Insertable<NutritionIntakeRow> custom({
    Expression<String>? intakeDate,
    Expression<int>? caloriesKcal,
    Expression<int>? proteinGrams,
    Expression<int>? carbsGrams,
    Expression<int>? fatGrams,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (intakeDate != null) 'intake_date': intakeDate,
      if (caloriesKcal != null) 'calories_kcal': caloriesKcal,
      if (proteinGrams != null) 'protein_grams': proteinGrams,
      if (carbsGrams != null) 'carbs_grams': carbsGrams,
      if (fatGrams != null) 'fat_grams': fatGrams,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NutritionIntakesCompanion copyWith({
    Value<DateTime>? intakeDate,
    Value<int>? caloriesKcal,
    Value<int>? proteinGrams,
    Value<int>? carbsGrams,
    Value<int>? fatGrams,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NutritionIntakesCompanion(
      intakeDate: intakeDate ?? this.intakeDate,
      caloriesKcal: caloriesKcal ?? this.caloriesKcal,
      proteinGrams: proteinGrams ?? this.proteinGrams,
      carbsGrams: carbsGrams ?? this.carbsGrams,
      fatGrams: fatGrams ?? this.fatGrams,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (intakeDate.present) {
      map['intake_date'] = Variable<String>(
        $NutritionIntakesTable.$converterintakeDate.toSql(intakeDate.value),
      );
    }
    if (caloriesKcal.present) {
      map['calories_kcal'] = Variable<int>(caloriesKcal.value);
    }
    if (proteinGrams.present) {
      map['protein_grams'] = Variable<int>(proteinGrams.value);
    }
    if (carbsGrams.present) {
      map['carbs_grams'] = Variable<int>(carbsGrams.value);
    }
    if (fatGrams.present) {
      map['fat_grams'] = Variable<int>(fatGrams.value);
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
    return (StringBuffer('NutritionIntakesCompanion(')
          ..write('intakeDate: $intakeDate, ')
          ..write('caloriesKcal: $caloriesKcal, ')
          ..write('proteinGrams: $proteinGrams, ')
          ..write('carbsGrams: $carbsGrams, ')
          ..write('fatGrams: $fatGrams, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $KpiSettingsTable extends KpiSettings
    with TableInfo<$KpiSettingsTable, KpiSettingsRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $KpiSettingsTable(this.attachedDatabase, [this._alias]);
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
  @override
  late final GeneratedColumnWithTypeConverter<DateTime?, String> planStartDate =
      GeneratedColumn<String>(
        'plan_start_date',
        aliasedName,
        true,
        type: DriftSqlType.string,
        requiredDuringInsert: false,
      ).withConverter<DateTime?>($KpiSettingsTable.$converterplanStartDaten);
  static const VerificationMeta _steadyWeightGramsMeta = const VerificationMeta(
    'steadyWeightGrams',
  );
  @override
  late final GeneratedColumn<int> steadyWeightGrams = GeneratedColumn<int>(
    'steady_weight_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _slightLossGramsMeta = const VerificationMeta(
    'slightLossGrams',
  );
  @override
  late final GeneratedColumn<int> slightLossGrams = GeneratedColumn<int>(
    'slight_loss_grams',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weightPeriodWeeksMeta = const VerificationMeta(
    'weightPeriodWeeks',
  );
  @override
  late final GeneratedColumn<int> weightPeriodWeeks = GeneratedColumn<int>(
    'weight_period_weeks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _weighDaysMeta = const VerificationMeta(
    'weighDays',
  );
  @override
  late final GeneratedColumn<int> weighDays = GeneratedColumn<int>(
    'weigh_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waistPeriodWeeksMeta = const VerificationMeta(
    'waistPeriodWeeks',
  );
  @override
  late final GeneratedColumn<int> waistPeriodWeeks = GeneratedColumn<int>(
    'waist_period_weeks',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waistLossMinMmMeta = const VerificationMeta(
    'waistLossMinMm',
  );
  @override
  late final GeneratedColumn<int> waistLossMinMm = GeneratedColumn<int>(
    'waist_loss_min_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waistLossMaxMmMeta = const VerificationMeta(
    'waistLossMaxMm',
  );
  @override
  late final GeneratedColumn<int> waistLossMaxMm = GeneratedColumn<int>(
    'waist_loss_max_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _waistEveryDaysMeta = const VerificationMeta(
    'waistEveryDays',
  );
  @override
  late final GeneratedColumn<int> waistEveryDays = GeneratedColumn<int>(
    'waist_every_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circumferenceGainMinMmMeta =
      const VerificationMeta('circumferenceGainMinMm');
  @override
  late final GeneratedColumn<int> circumferenceGainMinMm = GeneratedColumn<int>(
    'circumference_gain_min_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circumferenceGainMaxMmMeta =
      const VerificationMeta('circumferenceGainMaxMm');
  @override
  late final GeneratedColumn<int> circumferenceGainMaxMm = GeneratedColumn<int>(
    'circumference_gain_max_mm',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _circumferencePeriodWeeksMeta =
      const VerificationMeta('circumferencePeriodWeeks');
  @override
  late final GeneratedColumn<int> circumferencePeriodWeeks =
      GeneratedColumn<int>(
        'circumference_period_weeks',
        aliasedName,
        false,
        type: DriftSqlType.int,
        requiredDuringInsert: true,
      );
  static const VerificationMeta _circumferenceEveryDaysMeta =
      const VerificationMeta('circumferenceEveryDays');
  @override
  late final GeneratedColumn<int> circumferenceEveryDays = GeneratedColumn<int>(
    'circumference_every_days',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _showPreviousPhotosMeta =
      const VerificationMeta('showPreviousPhotos');
  @override
  late final GeneratedColumn<bool> showPreviousPhotos = GeneratedColumn<bool>(
    'show_previous_photos',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: true,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("show_previous_photos" IN (0, 1))',
    ),
  );
  static const VerificationMeta _photosEveryDaysMeta = const VerificationMeta(
    'photosEveryDays',
  );
  @override
  late final GeneratedColumn<int> photosEveryDays = GeneratedColumn<int>(
    'photos_every_days',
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
    planStartDate,
    steadyWeightGrams,
    slightLossGrams,
    weightPeriodWeeks,
    weighDays,
    waistPeriodWeeks,
    waistLossMinMm,
    waistLossMaxMm,
    waistEveryDays,
    circumferenceGainMinMm,
    circumferenceGainMaxMm,
    circumferencePeriodWeeks,
    circumferenceEveryDays,
    showPreviousPhotos,
    photosEveryDays,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'kpi_settings';
  @override
  VerificationContext validateIntegrity(
    Insertable<KpiSettingsRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('steady_weight_grams')) {
      context.handle(
        _steadyWeightGramsMeta,
        steadyWeightGrams.isAcceptableOrUnknown(
          data['steady_weight_grams']!,
          _steadyWeightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_steadyWeightGramsMeta);
    }
    if (data.containsKey('slight_loss_grams')) {
      context.handle(
        _slightLossGramsMeta,
        slightLossGrams.isAcceptableOrUnknown(
          data['slight_loss_grams']!,
          _slightLossGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_slightLossGramsMeta);
    }
    if (data.containsKey('weight_period_weeks')) {
      context.handle(
        _weightPeriodWeeksMeta,
        weightPeriodWeeks.isAcceptableOrUnknown(
          data['weight_period_weeks']!,
          _weightPeriodWeeksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightPeriodWeeksMeta);
    }
    if (data.containsKey('weigh_days')) {
      context.handle(
        _weighDaysMeta,
        weighDays.isAcceptableOrUnknown(data['weigh_days']!, _weighDaysMeta),
      );
    } else if (isInserting) {
      context.missing(_weighDaysMeta);
    }
    if (data.containsKey('waist_period_weeks')) {
      context.handle(
        _waistPeriodWeeksMeta,
        waistPeriodWeeks.isAcceptableOrUnknown(
          data['waist_period_weeks']!,
          _waistPeriodWeeksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waistPeriodWeeksMeta);
    }
    if (data.containsKey('waist_loss_min_mm')) {
      context.handle(
        _waistLossMinMmMeta,
        waistLossMinMm.isAcceptableOrUnknown(
          data['waist_loss_min_mm']!,
          _waistLossMinMmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waistLossMinMmMeta);
    }
    if (data.containsKey('waist_loss_max_mm')) {
      context.handle(
        _waistLossMaxMmMeta,
        waistLossMaxMm.isAcceptableOrUnknown(
          data['waist_loss_max_mm']!,
          _waistLossMaxMmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waistLossMaxMmMeta);
    }
    if (data.containsKey('waist_every_days')) {
      context.handle(
        _waistEveryDaysMeta,
        waistEveryDays.isAcceptableOrUnknown(
          data['waist_every_days']!,
          _waistEveryDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_waistEveryDaysMeta);
    }
    if (data.containsKey('circumference_gain_min_mm')) {
      context.handle(
        _circumferenceGainMinMmMeta,
        circumferenceGainMinMm.isAcceptableOrUnknown(
          data['circumference_gain_min_mm']!,
          _circumferenceGainMinMmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_circumferenceGainMinMmMeta);
    }
    if (data.containsKey('circumference_gain_max_mm')) {
      context.handle(
        _circumferenceGainMaxMmMeta,
        circumferenceGainMaxMm.isAcceptableOrUnknown(
          data['circumference_gain_max_mm']!,
          _circumferenceGainMaxMmMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_circumferenceGainMaxMmMeta);
    }
    if (data.containsKey('circumference_period_weeks')) {
      context.handle(
        _circumferencePeriodWeeksMeta,
        circumferencePeriodWeeks.isAcceptableOrUnknown(
          data['circumference_period_weeks']!,
          _circumferencePeriodWeeksMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_circumferencePeriodWeeksMeta);
    }
    if (data.containsKey('circumference_every_days')) {
      context.handle(
        _circumferenceEveryDaysMeta,
        circumferenceEveryDays.isAcceptableOrUnknown(
          data['circumference_every_days']!,
          _circumferenceEveryDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_circumferenceEveryDaysMeta);
    }
    if (data.containsKey('show_previous_photos')) {
      context.handle(
        _showPreviousPhotosMeta,
        showPreviousPhotos.isAcceptableOrUnknown(
          data['show_previous_photos']!,
          _showPreviousPhotosMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_showPreviousPhotosMeta);
    }
    if (data.containsKey('photos_every_days')) {
      context.handle(
        _photosEveryDaysMeta,
        photosEveryDays.isAcceptableOrUnknown(
          data['photos_every_days']!,
          _photosEveryDaysMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_photosEveryDaysMeta);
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
  KpiSettingsRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return KpiSettingsRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      planStartDate: $KpiSettingsTable.$converterplanStartDaten.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}plan_start_date'],
        ),
      ),
      steadyWeightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}steady_weight_grams'],
      )!,
      slightLossGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}slight_loss_grams'],
      )!,
      weightPeriodWeeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_period_weeks'],
      )!,
      weighDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weigh_days'],
      )!,
      waistPeriodWeeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waist_period_weeks'],
      )!,
      waistLossMinMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waist_loss_min_mm'],
      )!,
      waistLossMaxMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waist_loss_max_mm'],
      )!,
      waistEveryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}waist_every_days'],
      )!,
      circumferenceGainMinMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}circumference_gain_min_mm'],
      )!,
      circumferenceGainMaxMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}circumference_gain_max_mm'],
      )!,
      circumferencePeriodWeeks: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}circumference_period_weeks'],
      )!,
      circumferenceEveryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}circumference_every_days'],
      )!,
      showPreviousPhotos: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}show_previous_photos'],
      )!,
      photosEveryDays: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}photos_every_days'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $KpiSettingsTable createAlias(String alias) {
    return $KpiSettingsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterplanStartDate =
      const CalendarDateConverter();
  static TypeConverter<DateTime?, String?> $converterplanStartDaten =
      NullAwareTypeConverter.wrap($converterplanStartDate);
}

class KpiSettingsRow extends DataClass implements Insertable<KpiSettingsRow> {
  /// Always 1: the app has one set of KPI settings.
  final int id;

  /// The day of the first measurements; null until the user sets it.
  final DateTime? planStartDate;

  /// How far the weight may move and still count as steady. 0.5 kg is 500.
  final int steadyWeightGrams;

  /// The loss up to which the weight counts as slightly lower.
  final int slightLossGrams;

  /// The weeks over which the weight is compared.
  final int weightPeriodWeeks;

  /// The days of the week to weigh on, as bits: Monday is bit 0.
  final int weighDays;

  /// The weeks over which the waist is compared.
  final int waistPeriodWeeks;

  /// The least the waist should lose in that time. 0.5 cm is 5.
  final int waistLossMinMm;

  /// The most the waist should lose in that time.
  final int waistLossMaxMm;

  /// The days between two measurements of the waist.
  final int waistEveryDays;

  /// The least the arm, the chest and the thigh should gain.
  final int circumferenceGainMinMm;

  /// The most the arm, the chest and the thigh should gain.
  final int circumferenceGainMaxMm;

  /// The weeks over which the arm, the chest and the thigh are compared.
  final int circumferencePeriodWeeks;

  /// The days between two measurements of the arm, the chest and the thigh.
  final int circumferenceEveryDays;

  /// Whether the earlier body photos show without being asked for.
  final bool showPreviousPhotos;

  /// The days between two sets of body photos.
  final int photosEveryDays;
  final DateTime updatedAt;
  const KpiSettingsRow({
    required this.id,
    this.planStartDate,
    required this.steadyWeightGrams,
    required this.slightLossGrams,
    required this.weightPeriodWeeks,
    required this.weighDays,
    required this.waistPeriodWeeks,
    required this.waistLossMinMm,
    required this.waistLossMaxMm,
    required this.waistEveryDays,
    required this.circumferenceGainMinMm,
    required this.circumferenceGainMaxMm,
    required this.circumferencePeriodWeeks,
    required this.circumferenceEveryDays,
    required this.showPreviousPhotos,
    required this.photosEveryDays,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    if (!nullToAbsent || planStartDate != null) {
      map['plan_start_date'] = Variable<String>(
        $KpiSettingsTable.$converterplanStartDaten.toSql(planStartDate),
      );
    }
    map['steady_weight_grams'] = Variable<int>(steadyWeightGrams);
    map['slight_loss_grams'] = Variable<int>(slightLossGrams);
    map['weight_period_weeks'] = Variable<int>(weightPeriodWeeks);
    map['weigh_days'] = Variable<int>(weighDays);
    map['waist_period_weeks'] = Variable<int>(waistPeriodWeeks);
    map['waist_loss_min_mm'] = Variable<int>(waistLossMinMm);
    map['waist_loss_max_mm'] = Variable<int>(waistLossMaxMm);
    map['waist_every_days'] = Variable<int>(waistEveryDays);
    map['circumference_gain_min_mm'] = Variable<int>(circumferenceGainMinMm);
    map['circumference_gain_max_mm'] = Variable<int>(circumferenceGainMaxMm);
    map['circumference_period_weeks'] = Variable<int>(circumferencePeriodWeeks);
    map['circumference_every_days'] = Variable<int>(circumferenceEveryDays);
    map['show_previous_photos'] = Variable<bool>(showPreviousPhotos);
    map['photos_every_days'] = Variable<int>(photosEveryDays);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  KpiSettingsCompanion toCompanion(bool nullToAbsent) {
    return KpiSettingsCompanion(
      id: Value(id),
      planStartDate: planStartDate == null && nullToAbsent
          ? const Value.absent()
          : Value(planStartDate),
      steadyWeightGrams: Value(steadyWeightGrams),
      slightLossGrams: Value(slightLossGrams),
      weightPeriodWeeks: Value(weightPeriodWeeks),
      weighDays: Value(weighDays),
      waistPeriodWeeks: Value(waistPeriodWeeks),
      waistLossMinMm: Value(waistLossMinMm),
      waistLossMaxMm: Value(waistLossMaxMm),
      waistEveryDays: Value(waistEveryDays),
      circumferenceGainMinMm: Value(circumferenceGainMinMm),
      circumferenceGainMaxMm: Value(circumferenceGainMaxMm),
      circumferencePeriodWeeks: Value(circumferencePeriodWeeks),
      circumferenceEveryDays: Value(circumferenceEveryDays),
      showPreviousPhotos: Value(showPreviousPhotos),
      photosEveryDays: Value(photosEveryDays),
      updatedAt: Value(updatedAt),
    );
  }

  factory KpiSettingsRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return KpiSettingsRow(
      id: serializer.fromJson<int>(json['id']),
      planStartDate: serializer.fromJson<DateTime?>(json['planStartDate']),
      steadyWeightGrams: serializer.fromJson<int>(json['steadyWeightGrams']),
      slightLossGrams: serializer.fromJson<int>(json['slightLossGrams']),
      weightPeriodWeeks: serializer.fromJson<int>(json['weightPeriodWeeks']),
      weighDays: serializer.fromJson<int>(json['weighDays']),
      waistPeriodWeeks: serializer.fromJson<int>(json['waistPeriodWeeks']),
      waistLossMinMm: serializer.fromJson<int>(json['waistLossMinMm']),
      waistLossMaxMm: serializer.fromJson<int>(json['waistLossMaxMm']),
      waistEveryDays: serializer.fromJson<int>(json['waistEveryDays']),
      circumferenceGainMinMm: serializer.fromJson<int>(
        json['circumferenceGainMinMm'],
      ),
      circumferenceGainMaxMm: serializer.fromJson<int>(
        json['circumferenceGainMaxMm'],
      ),
      circumferencePeriodWeeks: serializer.fromJson<int>(
        json['circumferencePeriodWeeks'],
      ),
      circumferenceEveryDays: serializer.fromJson<int>(
        json['circumferenceEveryDays'],
      ),
      showPreviousPhotos: serializer.fromJson<bool>(json['showPreviousPhotos']),
      photosEveryDays: serializer.fromJson<int>(json['photosEveryDays']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'planStartDate': serializer.toJson<DateTime?>(planStartDate),
      'steadyWeightGrams': serializer.toJson<int>(steadyWeightGrams),
      'slightLossGrams': serializer.toJson<int>(slightLossGrams),
      'weightPeriodWeeks': serializer.toJson<int>(weightPeriodWeeks),
      'weighDays': serializer.toJson<int>(weighDays),
      'waistPeriodWeeks': serializer.toJson<int>(waistPeriodWeeks),
      'waistLossMinMm': serializer.toJson<int>(waistLossMinMm),
      'waistLossMaxMm': serializer.toJson<int>(waistLossMaxMm),
      'waistEveryDays': serializer.toJson<int>(waistEveryDays),
      'circumferenceGainMinMm': serializer.toJson<int>(circumferenceGainMinMm),
      'circumferenceGainMaxMm': serializer.toJson<int>(circumferenceGainMaxMm),
      'circumferencePeriodWeeks': serializer.toJson<int>(
        circumferencePeriodWeeks,
      ),
      'circumferenceEveryDays': serializer.toJson<int>(circumferenceEveryDays),
      'showPreviousPhotos': serializer.toJson<bool>(showPreviousPhotos),
      'photosEveryDays': serializer.toJson<int>(photosEveryDays),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  KpiSettingsRow copyWith({
    int? id,
    Value<DateTime?> planStartDate = const Value.absent(),
    int? steadyWeightGrams,
    int? slightLossGrams,
    int? weightPeriodWeeks,
    int? weighDays,
    int? waistPeriodWeeks,
    int? waistLossMinMm,
    int? waistLossMaxMm,
    int? waistEveryDays,
    int? circumferenceGainMinMm,
    int? circumferenceGainMaxMm,
    int? circumferencePeriodWeeks,
    int? circumferenceEveryDays,
    bool? showPreviousPhotos,
    int? photosEveryDays,
    DateTime? updatedAt,
  }) => KpiSettingsRow(
    id: id ?? this.id,
    planStartDate: planStartDate.present
        ? planStartDate.value
        : this.planStartDate,
    steadyWeightGrams: steadyWeightGrams ?? this.steadyWeightGrams,
    slightLossGrams: slightLossGrams ?? this.slightLossGrams,
    weightPeriodWeeks: weightPeriodWeeks ?? this.weightPeriodWeeks,
    weighDays: weighDays ?? this.weighDays,
    waistPeriodWeeks: waistPeriodWeeks ?? this.waistPeriodWeeks,
    waistLossMinMm: waistLossMinMm ?? this.waistLossMinMm,
    waistLossMaxMm: waistLossMaxMm ?? this.waistLossMaxMm,
    waistEveryDays: waistEveryDays ?? this.waistEveryDays,
    circumferenceGainMinMm:
        circumferenceGainMinMm ?? this.circumferenceGainMinMm,
    circumferenceGainMaxMm:
        circumferenceGainMaxMm ?? this.circumferenceGainMaxMm,
    circumferencePeriodWeeks:
        circumferencePeriodWeeks ?? this.circumferencePeriodWeeks,
    circumferenceEveryDays:
        circumferenceEveryDays ?? this.circumferenceEveryDays,
    showPreviousPhotos: showPreviousPhotos ?? this.showPreviousPhotos,
    photosEveryDays: photosEveryDays ?? this.photosEveryDays,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  KpiSettingsRow copyWithCompanion(KpiSettingsCompanion data) {
    return KpiSettingsRow(
      id: data.id.present ? data.id.value : this.id,
      planStartDate: data.planStartDate.present
          ? data.planStartDate.value
          : this.planStartDate,
      steadyWeightGrams: data.steadyWeightGrams.present
          ? data.steadyWeightGrams.value
          : this.steadyWeightGrams,
      slightLossGrams: data.slightLossGrams.present
          ? data.slightLossGrams.value
          : this.slightLossGrams,
      weightPeriodWeeks: data.weightPeriodWeeks.present
          ? data.weightPeriodWeeks.value
          : this.weightPeriodWeeks,
      weighDays: data.weighDays.present ? data.weighDays.value : this.weighDays,
      waistPeriodWeeks: data.waistPeriodWeeks.present
          ? data.waistPeriodWeeks.value
          : this.waistPeriodWeeks,
      waistLossMinMm: data.waistLossMinMm.present
          ? data.waistLossMinMm.value
          : this.waistLossMinMm,
      waistLossMaxMm: data.waistLossMaxMm.present
          ? data.waistLossMaxMm.value
          : this.waistLossMaxMm,
      waistEveryDays: data.waistEveryDays.present
          ? data.waistEveryDays.value
          : this.waistEveryDays,
      circumferenceGainMinMm: data.circumferenceGainMinMm.present
          ? data.circumferenceGainMinMm.value
          : this.circumferenceGainMinMm,
      circumferenceGainMaxMm: data.circumferenceGainMaxMm.present
          ? data.circumferenceGainMaxMm.value
          : this.circumferenceGainMaxMm,
      circumferencePeriodWeeks: data.circumferencePeriodWeeks.present
          ? data.circumferencePeriodWeeks.value
          : this.circumferencePeriodWeeks,
      circumferenceEveryDays: data.circumferenceEveryDays.present
          ? data.circumferenceEveryDays.value
          : this.circumferenceEveryDays,
      showPreviousPhotos: data.showPreviousPhotos.present
          ? data.showPreviousPhotos.value
          : this.showPreviousPhotos,
      photosEveryDays: data.photosEveryDays.present
          ? data.photosEveryDays.value
          : this.photosEveryDays,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('KpiSettingsRow(')
          ..write('id: $id, ')
          ..write('planStartDate: $planStartDate, ')
          ..write('steadyWeightGrams: $steadyWeightGrams, ')
          ..write('slightLossGrams: $slightLossGrams, ')
          ..write('weightPeriodWeeks: $weightPeriodWeeks, ')
          ..write('weighDays: $weighDays, ')
          ..write('waistPeriodWeeks: $waistPeriodWeeks, ')
          ..write('waistLossMinMm: $waistLossMinMm, ')
          ..write('waistLossMaxMm: $waistLossMaxMm, ')
          ..write('waistEveryDays: $waistEveryDays, ')
          ..write('circumferenceGainMinMm: $circumferenceGainMinMm, ')
          ..write('circumferenceGainMaxMm: $circumferenceGainMaxMm, ')
          ..write('circumferencePeriodWeeks: $circumferencePeriodWeeks, ')
          ..write('circumferenceEveryDays: $circumferenceEveryDays, ')
          ..write('showPreviousPhotos: $showPreviousPhotos, ')
          ..write('photosEveryDays: $photosEveryDays, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    planStartDate,
    steadyWeightGrams,
    slightLossGrams,
    weightPeriodWeeks,
    weighDays,
    waistPeriodWeeks,
    waistLossMinMm,
    waistLossMaxMm,
    waistEveryDays,
    circumferenceGainMinMm,
    circumferenceGainMaxMm,
    circumferencePeriodWeeks,
    circumferenceEveryDays,
    showPreviousPhotos,
    photosEveryDays,
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is KpiSettingsRow &&
          other.id == this.id &&
          other.planStartDate == this.planStartDate &&
          other.steadyWeightGrams == this.steadyWeightGrams &&
          other.slightLossGrams == this.slightLossGrams &&
          other.weightPeriodWeeks == this.weightPeriodWeeks &&
          other.weighDays == this.weighDays &&
          other.waistPeriodWeeks == this.waistPeriodWeeks &&
          other.waistLossMinMm == this.waistLossMinMm &&
          other.waistLossMaxMm == this.waistLossMaxMm &&
          other.waistEveryDays == this.waistEveryDays &&
          other.circumferenceGainMinMm == this.circumferenceGainMinMm &&
          other.circumferenceGainMaxMm == this.circumferenceGainMaxMm &&
          other.circumferencePeriodWeeks == this.circumferencePeriodWeeks &&
          other.circumferenceEveryDays == this.circumferenceEveryDays &&
          other.showPreviousPhotos == this.showPreviousPhotos &&
          other.photosEveryDays == this.photosEveryDays &&
          other.updatedAt == this.updatedAt);
}

class KpiSettingsCompanion extends UpdateCompanion<KpiSettingsRow> {
  final Value<int> id;
  final Value<DateTime?> planStartDate;
  final Value<int> steadyWeightGrams;
  final Value<int> slightLossGrams;
  final Value<int> weightPeriodWeeks;
  final Value<int> weighDays;
  final Value<int> waistPeriodWeeks;
  final Value<int> waistLossMinMm;
  final Value<int> waistLossMaxMm;
  final Value<int> waistEveryDays;
  final Value<int> circumferenceGainMinMm;
  final Value<int> circumferenceGainMaxMm;
  final Value<int> circumferencePeriodWeeks;
  final Value<int> circumferenceEveryDays;
  final Value<bool> showPreviousPhotos;
  final Value<int> photosEveryDays;
  final Value<DateTime> updatedAt;
  const KpiSettingsCompanion({
    this.id = const Value.absent(),
    this.planStartDate = const Value.absent(),
    this.steadyWeightGrams = const Value.absent(),
    this.slightLossGrams = const Value.absent(),
    this.weightPeriodWeeks = const Value.absent(),
    this.weighDays = const Value.absent(),
    this.waistPeriodWeeks = const Value.absent(),
    this.waistLossMinMm = const Value.absent(),
    this.waistLossMaxMm = const Value.absent(),
    this.waistEveryDays = const Value.absent(),
    this.circumferenceGainMinMm = const Value.absent(),
    this.circumferenceGainMaxMm = const Value.absent(),
    this.circumferencePeriodWeeks = const Value.absent(),
    this.circumferenceEveryDays = const Value.absent(),
    this.showPreviousPhotos = const Value.absent(),
    this.photosEveryDays = const Value.absent(),
    this.updatedAt = const Value.absent(),
  });
  KpiSettingsCompanion.insert({
    this.id = const Value.absent(),
    this.planStartDate = const Value.absent(),
    required int steadyWeightGrams,
    required int slightLossGrams,
    required int weightPeriodWeeks,
    required int weighDays,
    required int waistPeriodWeeks,
    required int waistLossMinMm,
    required int waistLossMaxMm,
    required int waistEveryDays,
    required int circumferenceGainMinMm,
    required int circumferenceGainMaxMm,
    required int circumferencePeriodWeeks,
    required int circumferenceEveryDays,
    required bool showPreviousPhotos,
    required int photosEveryDays,
    this.updatedAt = const Value.absent(),
  }) : steadyWeightGrams = Value(steadyWeightGrams),
       slightLossGrams = Value(slightLossGrams),
       weightPeriodWeeks = Value(weightPeriodWeeks),
       weighDays = Value(weighDays),
       waistPeriodWeeks = Value(waistPeriodWeeks),
       waistLossMinMm = Value(waistLossMinMm),
       waistLossMaxMm = Value(waistLossMaxMm),
       waistEveryDays = Value(waistEveryDays),
       circumferenceGainMinMm = Value(circumferenceGainMinMm),
       circumferenceGainMaxMm = Value(circumferenceGainMaxMm),
       circumferencePeriodWeeks = Value(circumferencePeriodWeeks),
       circumferenceEveryDays = Value(circumferenceEveryDays),
       showPreviousPhotos = Value(showPreviousPhotos),
       photosEveryDays = Value(photosEveryDays);
  static Insertable<KpiSettingsRow> custom({
    Expression<int>? id,
    Expression<String>? planStartDate,
    Expression<int>? steadyWeightGrams,
    Expression<int>? slightLossGrams,
    Expression<int>? weightPeriodWeeks,
    Expression<int>? weighDays,
    Expression<int>? waistPeriodWeeks,
    Expression<int>? waistLossMinMm,
    Expression<int>? waistLossMaxMm,
    Expression<int>? waistEveryDays,
    Expression<int>? circumferenceGainMinMm,
    Expression<int>? circumferenceGainMaxMm,
    Expression<int>? circumferencePeriodWeeks,
    Expression<int>? circumferenceEveryDays,
    Expression<bool>? showPreviousPhotos,
    Expression<int>? photosEveryDays,
    Expression<DateTime>? updatedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (planStartDate != null) 'plan_start_date': planStartDate,
      if (steadyWeightGrams != null) 'steady_weight_grams': steadyWeightGrams,
      if (slightLossGrams != null) 'slight_loss_grams': slightLossGrams,
      if (weightPeriodWeeks != null) 'weight_period_weeks': weightPeriodWeeks,
      if (weighDays != null) 'weigh_days': weighDays,
      if (waistPeriodWeeks != null) 'waist_period_weeks': waistPeriodWeeks,
      if (waistLossMinMm != null) 'waist_loss_min_mm': waistLossMinMm,
      if (waistLossMaxMm != null) 'waist_loss_max_mm': waistLossMaxMm,
      if (waistEveryDays != null) 'waist_every_days': waistEveryDays,
      if (circumferenceGainMinMm != null)
        'circumference_gain_min_mm': circumferenceGainMinMm,
      if (circumferenceGainMaxMm != null)
        'circumference_gain_max_mm': circumferenceGainMaxMm,
      if (circumferencePeriodWeeks != null)
        'circumference_period_weeks': circumferencePeriodWeeks,
      if (circumferenceEveryDays != null)
        'circumference_every_days': circumferenceEveryDays,
      if (showPreviousPhotos != null)
        'show_previous_photos': showPreviousPhotos,
      if (photosEveryDays != null) 'photos_every_days': photosEveryDays,
      if (updatedAt != null) 'updated_at': updatedAt,
    });
  }

  KpiSettingsCompanion copyWith({
    Value<int>? id,
    Value<DateTime?>? planStartDate,
    Value<int>? steadyWeightGrams,
    Value<int>? slightLossGrams,
    Value<int>? weightPeriodWeeks,
    Value<int>? weighDays,
    Value<int>? waistPeriodWeeks,
    Value<int>? waistLossMinMm,
    Value<int>? waistLossMaxMm,
    Value<int>? waistEveryDays,
    Value<int>? circumferenceGainMinMm,
    Value<int>? circumferenceGainMaxMm,
    Value<int>? circumferencePeriodWeeks,
    Value<int>? circumferenceEveryDays,
    Value<bool>? showPreviousPhotos,
    Value<int>? photosEveryDays,
    Value<DateTime>? updatedAt,
  }) {
    return KpiSettingsCompanion(
      id: id ?? this.id,
      planStartDate: planStartDate ?? this.planStartDate,
      steadyWeightGrams: steadyWeightGrams ?? this.steadyWeightGrams,
      slightLossGrams: slightLossGrams ?? this.slightLossGrams,
      weightPeriodWeeks: weightPeriodWeeks ?? this.weightPeriodWeeks,
      weighDays: weighDays ?? this.weighDays,
      waistPeriodWeeks: waistPeriodWeeks ?? this.waistPeriodWeeks,
      waistLossMinMm: waistLossMinMm ?? this.waistLossMinMm,
      waistLossMaxMm: waistLossMaxMm ?? this.waistLossMaxMm,
      waistEveryDays: waistEveryDays ?? this.waistEveryDays,
      circumferenceGainMinMm:
          circumferenceGainMinMm ?? this.circumferenceGainMinMm,
      circumferenceGainMaxMm:
          circumferenceGainMaxMm ?? this.circumferenceGainMaxMm,
      circumferencePeriodWeeks:
          circumferencePeriodWeeks ?? this.circumferencePeriodWeeks,
      circumferenceEveryDays:
          circumferenceEveryDays ?? this.circumferenceEveryDays,
      showPreviousPhotos: showPreviousPhotos ?? this.showPreviousPhotos,
      photosEveryDays: photosEveryDays ?? this.photosEveryDays,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (planStartDate.present) {
      map['plan_start_date'] = Variable<String>(
        $KpiSettingsTable.$converterplanStartDaten.toSql(planStartDate.value),
      );
    }
    if (steadyWeightGrams.present) {
      map['steady_weight_grams'] = Variable<int>(steadyWeightGrams.value);
    }
    if (slightLossGrams.present) {
      map['slight_loss_grams'] = Variable<int>(slightLossGrams.value);
    }
    if (weightPeriodWeeks.present) {
      map['weight_period_weeks'] = Variable<int>(weightPeriodWeeks.value);
    }
    if (weighDays.present) {
      map['weigh_days'] = Variable<int>(weighDays.value);
    }
    if (waistPeriodWeeks.present) {
      map['waist_period_weeks'] = Variable<int>(waistPeriodWeeks.value);
    }
    if (waistLossMinMm.present) {
      map['waist_loss_min_mm'] = Variable<int>(waistLossMinMm.value);
    }
    if (waistLossMaxMm.present) {
      map['waist_loss_max_mm'] = Variable<int>(waistLossMaxMm.value);
    }
    if (waistEveryDays.present) {
      map['waist_every_days'] = Variable<int>(waistEveryDays.value);
    }
    if (circumferenceGainMinMm.present) {
      map['circumference_gain_min_mm'] = Variable<int>(
        circumferenceGainMinMm.value,
      );
    }
    if (circumferenceGainMaxMm.present) {
      map['circumference_gain_max_mm'] = Variable<int>(
        circumferenceGainMaxMm.value,
      );
    }
    if (circumferencePeriodWeeks.present) {
      map['circumference_period_weeks'] = Variable<int>(
        circumferencePeriodWeeks.value,
      );
    }
    if (circumferenceEveryDays.present) {
      map['circumference_every_days'] = Variable<int>(
        circumferenceEveryDays.value,
      );
    }
    if (showPreviousPhotos.present) {
      map['show_previous_photos'] = Variable<bool>(showPreviousPhotos.value);
    }
    if (photosEveryDays.present) {
      map['photos_every_days'] = Variable<int>(photosEveryDays.value);
    }
    if (updatedAt.present) {
      map['updated_at'] = Variable<DateTime>(updatedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('KpiSettingsCompanion(')
          ..write('id: $id, ')
          ..write('planStartDate: $planStartDate, ')
          ..write('steadyWeightGrams: $steadyWeightGrams, ')
          ..write('slightLossGrams: $slightLossGrams, ')
          ..write('weightPeriodWeeks: $weightPeriodWeeks, ')
          ..write('weighDays: $weighDays, ')
          ..write('waistPeriodWeeks: $waistPeriodWeeks, ')
          ..write('waistLossMinMm: $waistLossMinMm, ')
          ..write('waistLossMaxMm: $waistLossMaxMm, ')
          ..write('waistEveryDays: $waistEveryDays, ')
          ..write('circumferenceGainMinMm: $circumferenceGainMinMm, ')
          ..write('circumferenceGainMaxMm: $circumferenceGainMaxMm, ')
          ..write('circumferencePeriodWeeks: $circumferencePeriodWeeks, ')
          ..write('circumferenceEveryDays: $circumferenceEveryDays, ')
          ..write('showPreviousPhotos: $showPreviousPhotos, ')
          ..write('photosEveryDays: $photosEveryDays, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }
}

class $WeightMeasurementsTable extends WeightMeasurements
    with TableInfo<$WeightMeasurementsTable, WeightMeasurementRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $WeightMeasurementsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String>
  measurementDate = GeneratedColumn<String>(
    'measurement_date',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  ).withConverter<DateTime>($WeightMeasurementsTable.$convertermeasurementDate);
  static const VerificationMeta _weightGramsMeta = const VerificationMeta(
    'weightGrams',
  );
  @override
  late final GeneratedColumn<int> weightGrams = GeneratedColumn<int>(
    'weight_grams',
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
    measurementDate,
    weightGrams,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'weight_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<WeightMeasurementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('weight_grams')) {
      context.handle(
        _weightGramsMeta,
        weightGrams.isAcceptableOrUnknown(
          data['weight_grams']!,
          _weightGramsMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_weightGramsMeta);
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
  Set<GeneratedColumn> get $primaryKey => {measurementDate};
  @override
  WeightMeasurementRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return WeightMeasurementRow(
      measurementDate: $WeightMeasurementsTable.$convertermeasurementDate
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}measurement_date'],
            )!,
          ),
      weightGrams: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}weight_grams'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $WeightMeasurementsTable createAlias(String alias) {
    return $WeightMeasurementsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertermeasurementDate =
      const CalendarDateConverter();
}

class WeightMeasurementRow extends DataClass
    implements Insertable<WeightMeasurementRow> {
  final DateTime measurementDate;

  /// 71.3 kg is 71300.
  final int weightGrams;
  final DateTime updatedAt;
  const WeightMeasurementRow({
    required this.measurementDate,
    required this.weightGrams,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['measurement_date'] = Variable<String>(
        $WeightMeasurementsTable.$convertermeasurementDate.toSql(
          measurementDate,
        ),
      );
    }
    map['weight_grams'] = Variable<int>(weightGrams);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  WeightMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return WeightMeasurementsCompanion(
      measurementDate: Value(measurementDate),
      weightGrams: Value(weightGrams),
      updatedAt: Value(updatedAt),
    );
  }

  factory WeightMeasurementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return WeightMeasurementRow(
      measurementDate: serializer.fromJson<DateTime>(json['measurementDate']),
      weightGrams: serializer.fromJson<int>(json['weightGrams']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'measurementDate': serializer.toJson<DateTime>(measurementDate),
      'weightGrams': serializer.toJson<int>(weightGrams),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  WeightMeasurementRow copyWith({
    DateTime? measurementDate,
    int? weightGrams,
    DateTime? updatedAt,
  }) => WeightMeasurementRow(
    measurementDate: measurementDate ?? this.measurementDate,
    weightGrams: weightGrams ?? this.weightGrams,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  WeightMeasurementRow copyWithCompanion(WeightMeasurementsCompanion data) {
    return WeightMeasurementRow(
      measurementDate: data.measurementDate.present
          ? data.measurementDate.value
          : this.measurementDate,
      weightGrams: data.weightGrams.present
          ? data.weightGrams.value
          : this.weightGrams,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('WeightMeasurementRow(')
          ..write('measurementDate: $measurementDate, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(measurementDate, weightGrams, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is WeightMeasurementRow &&
          other.measurementDate == this.measurementDate &&
          other.weightGrams == this.weightGrams &&
          other.updatedAt == this.updatedAt);
}

class WeightMeasurementsCompanion
    extends UpdateCompanion<WeightMeasurementRow> {
  final Value<DateTime> measurementDate;
  final Value<int> weightGrams;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const WeightMeasurementsCompanion({
    this.measurementDate = const Value.absent(),
    this.weightGrams = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  WeightMeasurementsCompanion.insert({
    required DateTime measurementDate,
    required int weightGrams,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : measurementDate = Value(measurementDate),
       weightGrams = Value(weightGrams);
  static Insertable<WeightMeasurementRow> custom({
    Expression<String>? measurementDate,
    Expression<int>? weightGrams,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (measurementDate != null) 'measurement_date': measurementDate,
      if (weightGrams != null) 'weight_grams': weightGrams,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  WeightMeasurementsCompanion copyWith({
    Value<DateTime>? measurementDate,
    Value<int>? weightGrams,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return WeightMeasurementsCompanion(
      measurementDate: measurementDate ?? this.measurementDate,
      weightGrams: weightGrams ?? this.weightGrams,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (measurementDate.present) {
      map['measurement_date'] = Variable<String>(
        $WeightMeasurementsTable.$convertermeasurementDate.toSql(
          measurementDate.value,
        ),
      );
    }
    if (weightGrams.present) {
      map['weight_grams'] = Variable<int>(weightGrams.value);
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
    return (StringBuffer('WeightMeasurementsCompanion(')
          ..write('measurementDate: $measurementDate, ')
          ..write('weightGrams: $weightGrams, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CircumferenceMeasurementsTable extends CircumferenceMeasurements
    with
        TableInfo<
          $CircumferenceMeasurementsTable,
          CircumferenceMeasurementRow
        > {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CircumferenceMeasurementsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String>
  measurementDate =
      GeneratedColumn<String>(
        'measurement_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>(
        $CircumferenceMeasurementsTable.$convertermeasurementDate,
      );
  static const VerificationMeta _bodyPartMeta = const VerificationMeta(
    'bodyPart',
  );
  @override
  late final GeneratedColumn<String> bodyPart = GeneratedColumn<String>(
    'body_part',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _lengthMmMeta = const VerificationMeta(
    'lengthMm',
  );
  @override
  late final GeneratedColumn<int> lengthMm = GeneratedColumn<int>(
    'length_mm',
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
    measurementDate,
    bodyPart,
    lengthMm,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'circumference_measurements';
  @override
  VerificationContext validateIntegrity(
    Insertable<CircumferenceMeasurementRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('body_part')) {
      context.handle(
        _bodyPartMeta,
        bodyPart.isAcceptableOrUnknown(data['body_part']!, _bodyPartMeta),
      );
    } else if (isInserting) {
      context.missing(_bodyPartMeta);
    }
    if (data.containsKey('length_mm')) {
      context.handle(
        _lengthMmMeta,
        lengthMm.isAcceptableOrUnknown(data['length_mm']!, _lengthMmMeta),
      );
    } else if (isInserting) {
      context.missing(_lengthMmMeta);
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
  Set<GeneratedColumn> get $primaryKey => {measurementDate, bodyPart};
  @override
  CircumferenceMeasurementRow map(
    Map<String, dynamic> data, {
    String? tablePrefix,
  }) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CircumferenceMeasurementRow(
      measurementDate: $CircumferenceMeasurementsTable.$convertermeasurementDate
          .fromSql(
            attachedDatabase.typeMapping.read(
              DriftSqlType.string,
              data['${effectivePrefix}measurement_date'],
            )!,
          ),
      bodyPart: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}body_part'],
      )!,
      lengthMm: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}length_mm'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $CircumferenceMeasurementsTable createAlias(String alias) {
    return $CircumferenceMeasurementsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertermeasurementDate =
      const CalendarDateConverter();
}

class CircumferenceMeasurementRow extends DataClass
    implements Insertable<CircumferenceMeasurementRow> {
  final DateTime measurementDate;

  /// The name of the part measured: `waist`, `arm`, `chest` or `thigh`.
  final String bodyPart;

  /// 87.4 cm is 874.
  final int lengthMm;
  final DateTime updatedAt;
  const CircumferenceMeasurementRow({
    required this.measurementDate,
    required this.bodyPart,
    required this.lengthMm,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['measurement_date'] = Variable<String>(
        $CircumferenceMeasurementsTable.$convertermeasurementDate.toSql(
          measurementDate,
        ),
      );
    }
    map['body_part'] = Variable<String>(bodyPart);
    map['length_mm'] = Variable<int>(lengthMm);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  CircumferenceMeasurementsCompanion toCompanion(bool nullToAbsent) {
    return CircumferenceMeasurementsCompanion(
      measurementDate: Value(measurementDate),
      bodyPart: Value(bodyPart),
      lengthMm: Value(lengthMm),
      updatedAt: Value(updatedAt),
    );
  }

  factory CircumferenceMeasurementRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CircumferenceMeasurementRow(
      measurementDate: serializer.fromJson<DateTime>(json['measurementDate']),
      bodyPart: serializer.fromJson<String>(json['bodyPart']),
      lengthMm: serializer.fromJson<int>(json['lengthMm']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'measurementDate': serializer.toJson<DateTime>(measurementDate),
      'bodyPart': serializer.toJson<String>(bodyPart),
      'lengthMm': serializer.toJson<int>(lengthMm),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  CircumferenceMeasurementRow copyWith({
    DateTime? measurementDate,
    String? bodyPart,
    int? lengthMm,
    DateTime? updatedAt,
  }) => CircumferenceMeasurementRow(
    measurementDate: measurementDate ?? this.measurementDate,
    bodyPart: bodyPart ?? this.bodyPart,
    lengthMm: lengthMm ?? this.lengthMm,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  CircumferenceMeasurementRow copyWithCompanion(
    CircumferenceMeasurementsCompanion data,
  ) {
    return CircumferenceMeasurementRow(
      measurementDate: data.measurementDate.present
          ? data.measurementDate.value
          : this.measurementDate,
      bodyPart: data.bodyPart.present ? data.bodyPart.value : this.bodyPart,
      lengthMm: data.lengthMm.present ? data.lengthMm.value : this.lengthMm,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CircumferenceMeasurementRow(')
          ..write('measurementDate: $measurementDate, ')
          ..write('bodyPart: $bodyPart, ')
          ..write('lengthMm: $lengthMm, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(measurementDate, bodyPart, lengthMm, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CircumferenceMeasurementRow &&
          other.measurementDate == this.measurementDate &&
          other.bodyPart == this.bodyPart &&
          other.lengthMm == this.lengthMm &&
          other.updatedAt == this.updatedAt);
}

class CircumferenceMeasurementsCompanion
    extends UpdateCompanion<CircumferenceMeasurementRow> {
  final Value<DateTime> measurementDate;
  final Value<String> bodyPart;
  final Value<int> lengthMm;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const CircumferenceMeasurementsCompanion({
    this.measurementDate = const Value.absent(),
    this.bodyPart = const Value.absent(),
    this.lengthMm = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CircumferenceMeasurementsCompanion.insert({
    required DateTime measurementDate,
    required String bodyPart,
    required int lengthMm,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : measurementDate = Value(measurementDate),
       bodyPart = Value(bodyPart),
       lengthMm = Value(lengthMm);
  static Insertable<CircumferenceMeasurementRow> custom({
    Expression<String>? measurementDate,
    Expression<String>? bodyPart,
    Expression<int>? lengthMm,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (measurementDate != null) 'measurement_date': measurementDate,
      if (bodyPart != null) 'body_part': bodyPart,
      if (lengthMm != null) 'length_mm': lengthMm,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CircumferenceMeasurementsCompanion copyWith({
    Value<DateTime>? measurementDate,
    Value<String>? bodyPart,
    Value<int>? lengthMm,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return CircumferenceMeasurementsCompanion(
      measurementDate: measurementDate ?? this.measurementDate,
      bodyPart: bodyPart ?? this.bodyPart,
      lengthMm: lengthMm ?? this.lengthMm,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (measurementDate.present) {
      map['measurement_date'] = Variable<String>(
        $CircumferenceMeasurementsTable.$convertermeasurementDate.toSql(
          measurementDate.value,
        ),
      );
    }
    if (bodyPart.present) {
      map['body_part'] = Variable<String>(bodyPart.value);
    }
    if (lengthMm.present) {
      map['length_mm'] = Variable<int>(lengthMm.value);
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
    return (StringBuffer('CircumferenceMeasurementsCompanion(')
          ..write('measurementDate: $measurementDate, ')
          ..write('bodyPart: $bodyPart, ')
          ..write('lengthMm: $lengthMm, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $ProgressPhotosTable extends ProgressPhotos
    with TableInfo<$ProgressPhotosTable, ProgressPhotoRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $ProgressPhotosTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> photoDate =
      GeneratedColumn<String>(
        'photo_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($ProgressPhotosTable.$converterphotoDate);
  static const VerificationMeta _positionMeta = const VerificationMeta(
    'position',
  );
  @override
  late final GeneratedColumn<int> position = GeneratedColumn<int>(
    'position',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _imageMeta = const VerificationMeta('image');
  @override
  late final GeneratedColumn<Uint8List> image = GeneratedColumn<Uint8List>(
    'image',
    aliasedName,
    false,
    type: DriftSqlType.blob,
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
    photoDate,
    position,
    image,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'progress_photos';
  @override
  VerificationContext validateIntegrity(
    Insertable<ProgressPhotoRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('position')) {
      context.handle(
        _positionMeta,
        position.isAcceptableOrUnknown(data['position']!, _positionMeta),
      );
    } else if (isInserting) {
      context.missing(_positionMeta);
    }
    if (data.containsKey('image')) {
      context.handle(
        _imageMeta,
        image.isAcceptableOrUnknown(data['image']!, _imageMeta),
      );
    } else if (isInserting) {
      context.missing(_imageMeta);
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
  ProgressPhotoRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return ProgressPhotoRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      photoDate: $ProgressPhotosTable.$converterphotoDate.fromSql(
        attachedDatabase.typeMapping.read(
          DriftSqlType.string,
          data['${effectivePrefix}photo_date'],
        )!,
      ),
      position: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}position'],
      )!,
      image: attachedDatabase.typeMapping.read(
        DriftSqlType.blob,
        data['${effectivePrefix}image'],
      )!,
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $ProgressPhotosTable createAlias(String alias) {
    return $ProgressPhotosTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $converterphotoDate =
      const CalendarDateConverter();
}

class ProgressPhotoRow extends DataClass
    implements Insertable<ProgressPhotoRow> {
  /// A UUID.
  final String id;

  /// The day the photo belongs to.
  final DateTime photoDate;

  /// The place among the photos of that day, from 0.
  final int position;

  /// The picture, usually a JPEG.
  final Uint8List image;
  final DateTime updatedAt;
  const ProgressPhotoRow({
    required this.id,
    required this.photoDate,
    required this.position,
    required this.image,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    {
      map['photo_date'] = Variable<String>(
        $ProgressPhotosTable.$converterphotoDate.toSql(photoDate),
      );
    }
    map['position'] = Variable<int>(position);
    map['image'] = Variable<Uint8List>(image);
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  ProgressPhotosCompanion toCompanion(bool nullToAbsent) {
    return ProgressPhotosCompanion(
      id: Value(id),
      photoDate: Value(photoDate),
      position: Value(position),
      image: Value(image),
      updatedAt: Value(updatedAt),
    );
  }

  factory ProgressPhotoRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return ProgressPhotoRow(
      id: serializer.fromJson<String>(json['id']),
      photoDate: serializer.fromJson<DateTime>(json['photoDate']),
      position: serializer.fromJson<int>(json['position']),
      image: serializer.fromJson<Uint8List>(json['image']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'photoDate': serializer.toJson<DateTime>(photoDate),
      'position': serializer.toJson<int>(position),
      'image': serializer.toJson<Uint8List>(image),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  ProgressPhotoRow copyWith({
    String? id,
    DateTime? photoDate,
    int? position,
    Uint8List? image,
    DateTime? updatedAt,
  }) => ProgressPhotoRow(
    id: id ?? this.id,
    photoDate: photoDate ?? this.photoDate,
    position: position ?? this.position,
    image: image ?? this.image,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  ProgressPhotoRow copyWithCompanion(ProgressPhotosCompanion data) {
    return ProgressPhotoRow(
      id: data.id.present ? data.id.value : this.id,
      photoDate: data.photoDate.present ? data.photoDate.value : this.photoDate,
      position: data.position.present ? data.position.value : this.position,
      image: data.image.present ? data.image.value : this.image,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('ProgressPhotoRow(')
          ..write('id: $id, ')
          ..write('photoDate: $photoDate, ')
          ..write('position: $position, ')
          ..write('image: $image, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(
    id,
    photoDate,
    position,
    $driftBlobEquality.hash(image),
    updatedAt,
  );
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is ProgressPhotoRow &&
          other.id == this.id &&
          other.photoDate == this.photoDate &&
          other.position == this.position &&
          $driftBlobEquality.equals(other.image, this.image) &&
          other.updatedAt == this.updatedAt);
}

class ProgressPhotosCompanion extends UpdateCompanion<ProgressPhotoRow> {
  final Value<String> id;
  final Value<DateTime> photoDate;
  final Value<int> position;
  final Value<Uint8List> image;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const ProgressPhotosCompanion({
    this.id = const Value.absent(),
    this.photoDate = const Value.absent(),
    this.position = const Value.absent(),
    this.image = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  ProgressPhotosCompanion.insert({
    required String id,
    required DateTime photoDate,
    required int position,
    required Uint8List image,
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       photoDate = Value(photoDate),
       position = Value(position),
       image = Value(image);
  static Insertable<ProgressPhotoRow> custom({
    Expression<String>? id,
    Expression<String>? photoDate,
    Expression<int>? position,
    Expression<Uint8List>? image,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (photoDate != null) 'photo_date': photoDate,
      if (position != null) 'position': position,
      if (image != null) 'image': image,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  ProgressPhotosCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? photoDate,
    Value<int>? position,
    Value<Uint8List>? image,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return ProgressPhotosCompanion(
      id: id ?? this.id,
      photoDate: photoDate ?? this.photoDate,
      position: position ?? this.position,
      image: image ?? this.image,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (photoDate.present) {
      map['photo_date'] = Variable<String>(
        $ProgressPhotosTable.$converterphotoDate.toSql(photoDate.value),
      );
    }
    if (position.present) {
      map['position'] = Variable<int>(position.value);
    }
    if (image.present) {
      map['image'] = Variable<Uint8List>(image.value);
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
    return (StringBuffer('ProgressPhotosCompanion(')
          ..write('id: $id, ')
          ..write('photoDate: $photoDate, ')
          ..write('position: $position, ')
          ..write('image: $image, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $NightsTable extends Nights with TableInfo<$NightsTable, NightRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $NightsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
    'id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _markedAtMeta = const VerificationMeta(
    'markedAt',
  );
  @override
  late final GeneratedColumn<DateTime> markedAt = GeneratedColumn<DateTime>(
    'marked_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _typedAsleepAtMeta = const VerificationMeta(
    'typedAsleepAt',
  );
  @override
  late final GeneratedColumn<DateTime> typedAsleepAt =
      GeneratedColumn<DateTime>(
        'typed_asleep_at',
        aliasedName,
        true,
        type: DriftSqlType.dateTime,
        requiredDuringInsert: false,
      );
  static const VerificationMeta _wokeAtMeta = const VerificationMeta('wokeAt');
  @override
  late final GeneratedColumn<DateTime> wokeAt = GeneratedColumn<DateTime>(
    'woke_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  static const VerificationMeta _ratingMeta = const VerificationMeta('rating');
  @override
  late final GeneratedColumn<String> rating = GeneratedColumn<String>(
    'rating',
    aliasedName,
    true,
    type: DriftSqlType.string,
    requiredDuringInsert: false,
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
    markedAt,
    typedAsleepAt,
    wokeAt,
    rating,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'nights';
  @override
  VerificationContext validateIntegrity(
    Insertable<NightRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('marked_at')) {
      context.handle(
        _markedAtMeta,
        markedAt.isAcceptableOrUnknown(data['marked_at']!, _markedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_markedAtMeta);
    }
    if (data.containsKey('typed_asleep_at')) {
      context.handle(
        _typedAsleepAtMeta,
        typedAsleepAt.isAcceptableOrUnknown(
          data['typed_asleep_at']!,
          _typedAsleepAtMeta,
        ),
      );
    }
    if (data.containsKey('woke_at')) {
      context.handle(
        _wokeAtMeta,
        wokeAt.isAcceptableOrUnknown(data['woke_at']!, _wokeAtMeta),
      );
    }
    if (data.containsKey('rating')) {
      context.handle(
        _ratingMeta,
        rating.isAcceptableOrUnknown(data['rating']!, _ratingMeta),
      );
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
  NightRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return NightRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}id'],
      )!,
      markedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}marked_at'],
      )!,
      typedAsleepAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}typed_asleep_at'],
      ),
      wokeAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}woke_at'],
      ),
      rating: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}rating'],
      ),
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $NightsTable createAlias(String alias) {
    return $NightsTable(attachedDatabase, alias);
  }
}

class NightRow extends DataClass implements Insertable<NightRow> {
  /// A UUID made in the app.
  final String id;

  /// When "Idę spać" was pressed; for a night typed in whole, when the user
  /// fell asleep.
  final DateTime markedAt;

  /// When the user fell asleep, typed in by hand or moved by "−10" and
  /// "+10"; null while it is counted from [markedAt].
  final DateTime? typedAsleepAt;

  /// When "Wstaję" was pressed, or the time typed in; null while the night
  /// goes on.
  final DateTime? wokeAt;

  /// The name of how the night felt, e.g. `good`; null until the user says.
  final String? rating;
  final DateTime updatedAt;
  const NightRow({
    required this.id,
    required this.markedAt,
    this.typedAsleepAt,
    this.wokeAt,
    this.rating,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['marked_at'] = Variable<DateTime>(markedAt);
    if (!nullToAbsent || typedAsleepAt != null) {
      map['typed_asleep_at'] = Variable<DateTime>(typedAsleepAt);
    }
    if (!nullToAbsent || wokeAt != null) {
      map['woke_at'] = Variable<DateTime>(wokeAt);
    }
    if (!nullToAbsent || rating != null) {
      map['rating'] = Variable<String>(rating);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  NightsCompanion toCompanion(bool nullToAbsent) {
    return NightsCompanion(
      id: Value(id),
      markedAt: Value(markedAt),
      typedAsleepAt: typedAsleepAt == null && nullToAbsent
          ? const Value.absent()
          : Value(typedAsleepAt),
      wokeAt: wokeAt == null && nullToAbsent
          ? const Value.absent()
          : Value(wokeAt),
      rating: rating == null && nullToAbsent
          ? const Value.absent()
          : Value(rating),
      updatedAt: Value(updatedAt),
    );
  }

  factory NightRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return NightRow(
      id: serializer.fromJson<String>(json['id']),
      markedAt: serializer.fromJson<DateTime>(json['markedAt']),
      typedAsleepAt: serializer.fromJson<DateTime?>(json['typedAsleepAt']),
      wokeAt: serializer.fromJson<DateTime?>(json['wokeAt']),
      rating: serializer.fromJson<String?>(json['rating']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'markedAt': serializer.toJson<DateTime>(markedAt),
      'typedAsleepAt': serializer.toJson<DateTime?>(typedAsleepAt),
      'wokeAt': serializer.toJson<DateTime?>(wokeAt),
      'rating': serializer.toJson<String?>(rating),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  NightRow copyWith({
    String? id,
    DateTime? markedAt,
    Value<DateTime?> typedAsleepAt = const Value.absent(),
    Value<DateTime?> wokeAt = const Value.absent(),
    Value<String?> rating = const Value.absent(),
    DateTime? updatedAt,
  }) => NightRow(
    id: id ?? this.id,
    markedAt: markedAt ?? this.markedAt,
    typedAsleepAt: typedAsleepAt.present
        ? typedAsleepAt.value
        : this.typedAsleepAt,
    wokeAt: wokeAt.present ? wokeAt.value : this.wokeAt,
    rating: rating.present ? rating.value : this.rating,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  NightRow copyWithCompanion(NightsCompanion data) {
    return NightRow(
      id: data.id.present ? data.id.value : this.id,
      markedAt: data.markedAt.present ? data.markedAt.value : this.markedAt,
      typedAsleepAt: data.typedAsleepAt.present
          ? data.typedAsleepAt.value
          : this.typedAsleepAt,
      wokeAt: data.wokeAt.present ? data.wokeAt.value : this.wokeAt,
      rating: data.rating.present ? data.rating.value : this.rating,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('NightRow(')
          ..write('id: $id, ')
          ..write('markedAt: $markedAt, ')
          ..write('typedAsleepAt: $typedAsleepAt, ')
          ..write('wokeAt: $wokeAt, ')
          ..write('rating: $rating, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, markedAt, typedAsleepAt, wokeAt, rating, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is NightRow &&
          other.id == this.id &&
          other.markedAt == this.markedAt &&
          other.typedAsleepAt == this.typedAsleepAt &&
          other.wokeAt == this.wokeAt &&
          other.rating == this.rating &&
          other.updatedAt == this.updatedAt);
}

class NightsCompanion extends UpdateCompanion<NightRow> {
  final Value<String> id;
  final Value<DateTime> markedAt;
  final Value<DateTime?> typedAsleepAt;
  final Value<DateTime?> wokeAt;
  final Value<String?> rating;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const NightsCompanion({
    this.id = const Value.absent(),
    this.markedAt = const Value.absent(),
    this.typedAsleepAt = const Value.absent(),
    this.wokeAt = const Value.absent(),
    this.rating = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  NightsCompanion.insert({
    required String id,
    required DateTime markedAt,
    this.typedAsleepAt = const Value.absent(),
    this.wokeAt = const Value.absent(),
    this.rating = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : id = Value(id),
       markedAt = Value(markedAt);
  static Insertable<NightRow> custom({
    Expression<String>? id,
    Expression<DateTime>? markedAt,
    Expression<DateTime>? typedAsleepAt,
    Expression<DateTime>? wokeAt,
    Expression<String>? rating,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (markedAt != null) 'marked_at': markedAt,
      if (typedAsleepAt != null) 'typed_asleep_at': typedAsleepAt,
      if (wokeAt != null) 'woke_at': wokeAt,
      if (rating != null) 'rating': rating,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  NightsCompanion copyWith({
    Value<String>? id,
    Value<DateTime>? markedAt,
    Value<DateTime?>? typedAsleepAt,
    Value<DateTime?>? wokeAt,
    Value<String?>? rating,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return NightsCompanion(
      id: id ?? this.id,
      markedAt: markedAt ?? this.markedAt,
      typedAsleepAt: typedAsleepAt ?? this.typedAsleepAt,
      wokeAt: wokeAt ?? this.wokeAt,
      rating: rating ?? this.rating,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (markedAt.present) {
      map['marked_at'] = Variable<DateTime>(markedAt.value);
    }
    if (typedAsleepAt.present) {
      map['typed_asleep_at'] = Variable<DateTime>(typedAsleepAt.value);
    }
    if (wokeAt.present) {
      map['woke_at'] = Variable<DateTime>(wokeAt.value);
    }
    if (rating.present) {
      map['rating'] = Variable<String>(rating.value);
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
    return (StringBuffer('NightsCompanion(')
          ..write('id: $id, ')
          ..write('markedAt: $markedAt, ')
          ..write('typedAsleepAt: $typedAsleepAt, ')
          ..write('wokeAt: $wokeAt, ')
          ..write('rating: $rating, ')
          ..write('updatedAt: $updatedAt, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $SyncStatesTable extends SyncStates
    with TableInfo<$SyncStatesTable, SyncStateRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncStatesTable(this.attachedDatabase, [this._alias]);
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
  static const VerificationMeta _accountIdMeta = const VerificationMeta(
    'accountId',
  );
  @override
  late final GeneratedColumn<String> accountId = GeneratedColumn<String>(
    'account_id',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _applyingRemoteMeta = const VerificationMeta(
    'applyingRemote',
  );
  @override
  late final GeneratedColumn<bool> applyingRemote = GeneratedColumn<bool>(
    'applying_remote',
    aliasedName,
    false,
    type: DriftSqlType.bool,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'CHECK ("applying_remote" IN (0, 1))',
    ),
    defaultValue: const Constant(false),
  );
  static const VerificationMeta _pulledSeqMeta = const VerificationMeta(
    'pulledSeq',
  );
  @override
  late final GeneratedColumn<int> pulledSeq = GeneratedColumn<int>(
    'pulled_seq',
    aliasedName,
    false,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultValue: const Constant(0),
  );
  static const VerificationMeta _syncedAtMeta = const VerificationMeta(
    'syncedAt',
  );
  @override
  late final GeneratedColumn<DateTime> syncedAt = GeneratedColumn<DateTime>(
    'synced_at',
    aliasedName,
    true,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: false,
  );
  @override
  List<GeneratedColumn> get $columns => [
    id,
    accountId,
    applyingRemote,
    pulledSeq,
    syncedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_states';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncStateRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('account_id')) {
      context.handle(
        _accountIdMeta,
        accountId.isAcceptableOrUnknown(data['account_id']!, _accountIdMeta),
      );
    } else if (isInserting) {
      context.missing(_accountIdMeta);
    }
    if (data.containsKey('applying_remote')) {
      context.handle(
        _applyingRemoteMeta,
        applyingRemote.isAcceptableOrUnknown(
          data['applying_remote']!,
          _applyingRemoteMeta,
        ),
      );
    }
    if (data.containsKey('pulled_seq')) {
      context.handle(
        _pulledSeqMeta,
        pulledSeq.isAcceptableOrUnknown(data['pulled_seq']!, _pulledSeqMeta),
      );
    }
    if (data.containsKey('synced_at')) {
      context.handle(
        _syncedAtMeta,
        syncedAt.isAcceptableOrUnknown(data['synced_at']!, _syncedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  SyncStateRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncStateRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      accountId: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}account_id'],
      )!,
      applyingRemote: attachedDatabase.typeMapping.read(
        DriftSqlType.bool,
        data['${effectivePrefix}applying_remote'],
      )!,
      pulledSeq: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}pulled_seq'],
      )!,
      syncedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}synced_at'],
      ),
    );
  }

  @override
  $SyncStatesTable createAlias(String alias) {
    return $SyncStatesTable(attachedDatabase, alias);
  }
}

class SyncStateRow extends DataClass implements Insertable<SyncStateRow> {
  /// Always 1: the device is bound to one account at a time.
  final int id;

  /// The account the rows are exchanged with. It stays after signing out, so
  /// what changes meanwhile goes to it later.
  final String accountId;

  /// True only inside the transaction that stores rows taken from the
  /// server: the change triggers stay quiet then.
  final bool applyingRemote;

  /// The server's number of the latest change taken from it.
  final int pulledSeq;

  /// When the last exchange ended well; null before the first one.
  final DateTime? syncedAt;
  const SyncStateRow({
    required this.id,
    required this.accountId,
    required this.applyingRemote,
    required this.pulledSeq,
    this.syncedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['account_id'] = Variable<String>(accountId);
    map['applying_remote'] = Variable<bool>(applyingRemote);
    map['pulled_seq'] = Variable<int>(pulledSeq);
    if (!nullToAbsent || syncedAt != null) {
      map['synced_at'] = Variable<DateTime>(syncedAt);
    }
    return map;
  }

  SyncStatesCompanion toCompanion(bool nullToAbsent) {
    return SyncStatesCompanion(
      id: Value(id),
      accountId: Value(accountId),
      applyingRemote: Value(applyingRemote),
      pulledSeq: Value(pulledSeq),
      syncedAt: syncedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(syncedAt),
    );
  }

  factory SyncStateRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncStateRow(
      id: serializer.fromJson<int>(json['id']),
      accountId: serializer.fromJson<String>(json['accountId']),
      applyingRemote: serializer.fromJson<bool>(json['applyingRemote']),
      pulledSeq: serializer.fromJson<int>(json['pulledSeq']),
      syncedAt: serializer.fromJson<DateTime?>(json['syncedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'accountId': serializer.toJson<String>(accountId),
      'applyingRemote': serializer.toJson<bool>(applyingRemote),
      'pulledSeq': serializer.toJson<int>(pulledSeq),
      'syncedAt': serializer.toJson<DateTime?>(syncedAt),
    };
  }

  SyncStateRow copyWith({
    int? id,
    String? accountId,
    bool? applyingRemote,
    int? pulledSeq,
    Value<DateTime?> syncedAt = const Value.absent(),
  }) => SyncStateRow(
    id: id ?? this.id,
    accountId: accountId ?? this.accountId,
    applyingRemote: applyingRemote ?? this.applyingRemote,
    pulledSeq: pulledSeq ?? this.pulledSeq,
    syncedAt: syncedAt.present ? syncedAt.value : this.syncedAt,
  );
  SyncStateRow copyWithCompanion(SyncStatesCompanion data) {
    return SyncStateRow(
      id: data.id.present ? data.id.value : this.id,
      accountId: data.accountId.present ? data.accountId.value : this.accountId,
      applyingRemote: data.applyingRemote.present
          ? data.applyingRemote.value
          : this.applyingRemote,
      pulledSeq: data.pulledSeq.present ? data.pulledSeq.value : this.pulledSeq,
      syncedAt: data.syncedAt.present ? data.syncedAt.value : this.syncedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncStateRow(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('applyingRemote: $applyingRemote, ')
          ..write('pulledSeq: $pulledSeq, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(id, accountId, applyingRemote, pulledSeq, syncedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncStateRow &&
          other.id == this.id &&
          other.accountId == this.accountId &&
          other.applyingRemote == this.applyingRemote &&
          other.pulledSeq == this.pulledSeq &&
          other.syncedAt == this.syncedAt);
}

class SyncStatesCompanion extends UpdateCompanion<SyncStateRow> {
  final Value<int> id;
  final Value<String> accountId;
  final Value<bool> applyingRemote;
  final Value<int> pulledSeq;
  final Value<DateTime?> syncedAt;
  const SyncStatesCompanion({
    this.id = const Value.absent(),
    this.accountId = const Value.absent(),
    this.applyingRemote = const Value.absent(),
    this.pulledSeq = const Value.absent(),
    this.syncedAt = const Value.absent(),
  });
  SyncStatesCompanion.insert({
    this.id = const Value.absent(),
    required String accountId,
    this.applyingRemote = const Value.absent(),
    this.pulledSeq = const Value.absent(),
    this.syncedAt = const Value.absent(),
  }) : accountId = Value(accountId);
  static Insertable<SyncStateRow> custom({
    Expression<int>? id,
    Expression<String>? accountId,
    Expression<bool>? applyingRemote,
    Expression<int>? pulledSeq,
    Expression<DateTime>? syncedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (accountId != null) 'account_id': accountId,
      if (applyingRemote != null) 'applying_remote': applyingRemote,
      if (pulledSeq != null) 'pulled_seq': pulledSeq,
      if (syncedAt != null) 'synced_at': syncedAt,
    });
  }

  SyncStatesCompanion copyWith({
    Value<int>? id,
    Value<String>? accountId,
    Value<bool>? applyingRemote,
    Value<int>? pulledSeq,
    Value<DateTime?>? syncedAt,
  }) {
    return SyncStatesCompanion(
      id: id ?? this.id,
      accountId: accountId ?? this.accountId,
      applyingRemote: applyingRemote ?? this.applyingRemote,
      pulledSeq: pulledSeq ?? this.pulledSeq,
      syncedAt: syncedAt ?? this.syncedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (accountId.present) {
      map['account_id'] = Variable<String>(accountId.value);
    }
    if (applyingRemote.present) {
      map['applying_remote'] = Variable<bool>(applyingRemote.value);
    }
    if (pulledSeq.present) {
      map['pulled_seq'] = Variable<int>(pulledSeq.value);
    }
    if (syncedAt.present) {
      map['synced_at'] = Variable<DateTime>(syncedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncStatesCompanion(')
          ..write('id: $id, ')
          ..write('accountId: $accountId, ')
          ..write('applyingRemote: $applyingRemote, ')
          ..write('pulledSeq: $pulledSeq, ')
          ..write('syncedAt: $syncedAt')
          ..write(')'))
        .toString();
  }
}

class $SyncChangesTable extends SyncChanges
    with TableInfo<$SyncChangesTable, SyncChangeRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $SyncChangesTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<int> id = GeneratedColumn<int>(
    'id',
    aliasedName,
    false,
    hasAutoIncrement: true,
    type: DriftSqlType.int,
    requiredDuringInsert: false,
    defaultConstraints: GeneratedColumn.constraintIsAlways(
      'PRIMARY KEY AUTOINCREMENT',
    ),
  );
  static const VerificationMeta _changedTableMeta = const VerificationMeta(
    'changedTable',
  );
  @override
  late final GeneratedColumn<String> changedTable = GeneratedColumn<String>(
    'changed_table',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _rowKeyMeta = const VerificationMeta('rowKey');
  @override
  late final GeneratedColumn<String> rowKey = GeneratedColumn<String>(
    'row_key',
    aliasedName,
    false,
    type: DriftSqlType.string,
    requiredDuringInsert: true,
  );
  static const VerificationMeta _changedAtMeta = const VerificationMeta(
    'changedAt',
  );
  @override
  late final GeneratedColumn<DateTime> changedAt = GeneratedColumn<DateTime>(
    'changed_at',
    aliasedName,
    false,
    type: DriftSqlType.dateTime,
    requiredDuringInsert: true,
  );
  @override
  List<GeneratedColumn> get $columns => [id, changedTable, rowKey, changedAt];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'sync_changes';
  @override
  VerificationContext validateIntegrity(
    Insertable<SyncChangeRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    }
    if (data.containsKey('changed_table')) {
      context.handle(
        _changedTableMeta,
        changedTable.isAcceptableOrUnknown(
          data['changed_table']!,
          _changedTableMeta,
        ),
      );
    } else if (isInserting) {
      context.missing(_changedTableMeta);
    }
    if (data.containsKey('row_key')) {
      context.handle(
        _rowKeyMeta,
        rowKey.isAcceptableOrUnknown(data['row_key']!, _rowKeyMeta),
      );
    } else if (isInserting) {
      context.missing(_rowKeyMeta);
    }
    if (data.containsKey('changed_at')) {
      context.handle(
        _changedAtMeta,
        changedAt.isAcceptableOrUnknown(data['changed_at']!, _changedAtMeta),
      );
    } else if (isInserting) {
      context.missing(_changedAtMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  List<Set<GeneratedColumn>> get uniqueKeys => [
    {changedTable, rowKey},
  ];
  @override
  SyncChangeRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return SyncChangeRow(
      id: attachedDatabase.typeMapping.read(
        DriftSqlType.int,
        data['${effectivePrefix}id'],
      )!,
      changedTable: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}changed_table'],
      )!,
      rowKey: attachedDatabase.typeMapping.read(
        DriftSqlType.string,
        data['${effectivePrefix}row_key'],
      )!,
      changedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}changed_at'],
      )!,
    );
  }

  @override
  $SyncChangesTable createAlias(String alias) {
    return $SyncChangesTable(attachedDatabase, alias);
  }
}

class SyncChangeRow extends DataClass implements Insertable<SyncChangeRow> {
  /// Never given twice: a row changed again gets a new entry, so sending
  /// the older state does not clear the newer change.
  final int id;

  /// The SQL name of the table the row is in.
  final String changedTable;

  /// The row's primary key as a JSON array, in the order of the key columns.
  final String rowKey;

  /// When the row last changed. For a row that is gone, when it was deleted.
  final DateTime changedAt;
  const SyncChangeRow({
    required this.id,
    required this.changedTable,
    required this.rowKey,
    required this.changedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<int>(id);
    map['changed_table'] = Variable<String>(changedTable);
    map['row_key'] = Variable<String>(rowKey);
    map['changed_at'] = Variable<DateTime>(changedAt);
    return map;
  }

  SyncChangesCompanion toCompanion(bool nullToAbsent) {
    return SyncChangesCompanion(
      id: Value(id),
      changedTable: Value(changedTable),
      rowKey: Value(rowKey),
      changedAt: Value(changedAt),
    );
  }

  factory SyncChangeRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return SyncChangeRow(
      id: serializer.fromJson<int>(json['id']),
      changedTable: serializer.fromJson<String>(json['changedTable']),
      rowKey: serializer.fromJson<String>(json['rowKey']),
      changedAt: serializer.fromJson<DateTime>(json['changedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<int>(id),
      'changedTable': serializer.toJson<String>(changedTable),
      'rowKey': serializer.toJson<String>(rowKey),
      'changedAt': serializer.toJson<DateTime>(changedAt),
    };
  }

  SyncChangeRow copyWith({
    int? id,
    String? changedTable,
    String? rowKey,
    DateTime? changedAt,
  }) => SyncChangeRow(
    id: id ?? this.id,
    changedTable: changedTable ?? this.changedTable,
    rowKey: rowKey ?? this.rowKey,
    changedAt: changedAt ?? this.changedAt,
  );
  SyncChangeRow copyWithCompanion(SyncChangesCompanion data) {
    return SyncChangeRow(
      id: data.id.present ? data.id.value : this.id,
      changedTable: data.changedTable.present
          ? data.changedTable.value
          : this.changedTable,
      rowKey: data.rowKey.present ? data.rowKey.value : this.rowKey,
      changedAt: data.changedAt.present ? data.changedAt.value : this.changedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('SyncChangeRow(')
          ..write('id: $id, ')
          ..write('changedTable: $changedTable, ')
          ..write('rowKey: $rowKey, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, changedTable, rowKey, changedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is SyncChangeRow &&
          other.id == this.id &&
          other.changedTable == this.changedTable &&
          other.rowKey == this.rowKey &&
          other.changedAt == this.changedAt);
}

class SyncChangesCompanion extends UpdateCompanion<SyncChangeRow> {
  final Value<int> id;
  final Value<String> changedTable;
  final Value<String> rowKey;
  final Value<DateTime> changedAt;
  const SyncChangesCompanion({
    this.id = const Value.absent(),
    this.changedTable = const Value.absent(),
    this.rowKey = const Value.absent(),
    this.changedAt = const Value.absent(),
  });
  SyncChangesCompanion.insert({
    this.id = const Value.absent(),
    required String changedTable,
    required String rowKey,
    required DateTime changedAt,
  }) : changedTable = Value(changedTable),
       rowKey = Value(rowKey),
       changedAt = Value(changedAt);
  static Insertable<SyncChangeRow> custom({
    Expression<int>? id,
    Expression<String>? changedTable,
    Expression<String>? rowKey,
    Expression<DateTime>? changedAt,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (changedTable != null) 'changed_table': changedTable,
      if (rowKey != null) 'row_key': rowKey,
      if (changedAt != null) 'changed_at': changedAt,
    });
  }

  SyncChangesCompanion copyWith({
    Value<int>? id,
    Value<String>? changedTable,
    Value<String>? rowKey,
    Value<DateTime>? changedAt,
  }) {
    return SyncChangesCompanion(
      id: id ?? this.id,
      changedTable: changedTable ?? this.changedTable,
      rowKey: rowKey ?? this.rowKey,
      changedAt: changedAt ?? this.changedAt,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<int>(id.value);
    }
    if (changedTable.present) {
      map['changed_table'] = Variable<String>(changedTable.value);
    }
    if (rowKey.present) {
      map['row_key'] = Variable<String>(rowKey.value);
    }
    if (changedAt.present) {
      map['changed_at'] = Variable<DateTime>(changedAt.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('SyncChangesCompanion(')
          ..write('id: $id, ')
          ..write('changedTable: $changedTable, ')
          ..write('rowKey: $rowKey, ')
          ..write('changedAt: $changedAt')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $SleepSettingsTable sleepSettings = $SleepSettingsTable(this);
  late final $WeeklyTrainingSchedulesTable weeklyTrainingSchedules =
      $WeeklyTrainingSchedulesTable(this);
  late final $ScheduledTrainingDaysTable scheduledTrainingDays =
      $ScheduledTrainingDaysTable(this);
  late final $TrainingLogsTable trainingLogs = $TrainingLogsTable(this);
  late final $TrainingPlansTable trainingPlans = $TrainingPlansTable(this);
  late final $PlanExercisesTable planExercises = $PlanExercisesTable(this);
  late final $TrainingSetsLogTable trainingSetsLog = $TrainingSetsLogTable(
    this,
  );
  late final $ExercisePhotosTable exercisePhotos = $ExercisePhotosTable(this);
  late final $FoodSettingsTable foodSettings = $FoodSettingsTable(this);
  late final $SupplementsTable supplements = $SupplementsTable(this);
  late final $SupplementIntakesTable supplementIntakes =
      $SupplementIntakesTable(this);
  late final $WaterIntakesTable waterIntakes = $WaterIntakesTable(this);
  late final $NutritionIntakesTable nutritionIntakes = $NutritionIntakesTable(
    this,
  );
  late final $KpiSettingsTable kpiSettings = $KpiSettingsTable(this);
  late final $WeightMeasurementsTable weightMeasurements =
      $WeightMeasurementsTable(this);
  late final $CircumferenceMeasurementsTable circumferenceMeasurements =
      $CircumferenceMeasurementsTable(this);
  late final $ProgressPhotosTable progressPhotos = $ProgressPhotosTable(this);
  late final $NightsTable nights = $NightsTable(this);
  late final $SyncStatesTable syncStates = $SyncStatesTable(this);
  late final $SyncChangesTable syncChanges = $SyncChangesTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    sleepSettings,
    weeklyTrainingSchedules,
    scheduledTrainingDays,
    trainingLogs,
    trainingPlans,
    planExercises,
    trainingSetsLog,
    exercisePhotos,
    foodSettings,
    supplements,
    supplementIntakes,
    waterIntakes,
    nutritionIntakes,
    kpiSettings,
    weightMeasurements,
    circumferenceMeasurements,
    progressPhotos,
    nights,
    syncStates,
    syncChanges,
  ];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules([
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'weekly_training_schedules',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('scheduled_training_days', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_exercises', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_logs',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('training_sets_log', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plan_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('training_sets_log', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'plan_exercises',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('exercise_photos', kind: UpdateKind.delete)],
    ),
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'supplements',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('supplement_intakes', kind: UpdateKind.delete)],
    ),
  ]);
}

typedef $$UserProfilesTableCreateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      required String firstName,
      required String lastName,
      Value<DateTime?> startDate,
      Value<DateTime> updatedAt,
    });
typedef $$UserProfilesTableUpdateCompanionBuilder =
    UserProfilesCompanion Function({
      Value<int> id,
      Value<String> firstName,
      Value<String> lastName,
      Value<DateTime?> startDate,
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

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String> get startDate =>
      $composableBuilder(
        column: $table.startDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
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

  ColumnOrderings<String> get startDate => $composableBuilder(
    column: $table.startDate,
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

  GeneratedColumnWithTypeConverter<DateTime?, String> get startDate =>
      $composableBuilder(column: $table.startDate, builder: (column) => column);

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
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion(
                id: id,
                firstName: firstName,
                lastName: lastName,
                startDate: startDate,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String firstName,
                required String lastName,
                Value<DateTime?> startDate = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => UserProfilesCompanion.insert(
                id: id,
                firstName: firstName,
                lastName: lastName,
                startDate: startDate,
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
typedef $$WeeklyTrainingSchedulesTableCreateCompanionBuilder =
    WeeklyTrainingSchedulesCompanion Function({
      required DateTime weekStartDate,
      required int trainingCount,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$WeeklyTrainingSchedulesTableUpdateCompanionBuilder =
    WeeklyTrainingSchedulesCompanion Function({
      Value<DateTime> weekStartDate,
      Value<int> trainingCount,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$WeeklyTrainingSchedulesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $WeeklyTrainingSchedulesTable,
          WeeklyTrainingScheduleRow
        > {
  $$WeeklyTrainingSchedulesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<
    $ScheduledTrainingDaysTable,
    List<ScheduledTrainingDayRow>
  >
  _scheduledTrainingDaysRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.scheduledTrainingDays,
        aliasName: 'weekly_training_schedules__week_start_date__scheduled_training_days__week_start_date',
      );

  $$ScheduledTrainingDaysTableProcessedTableManager
  get scheduledTrainingDaysRefs {
    final manager =
        $$ScheduledTrainingDaysTableTableManager(
          $_db,
          $_db.scheduledTrainingDays,
        ).filter(
          (f) => f.weekStartDate.weekStartDate.sqlEquals(
            $_itemColumn<String>('week_start_date')!,
          ),
        );

    final cache = $_typedResult.readTableOrNull(
      _scheduledTrainingDaysRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$WeeklyTrainingSchedulesTableFilterComposer
    extends Composer<_$AppDatabase, $WeeklyTrainingSchedulesTable> {
  $$WeeklyTrainingSchedulesTableFilterComposer({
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

  Expression<bool> scheduledTrainingDaysRefs(
    Expression<bool> Function($$ScheduledTrainingDaysTableFilterComposer f) f,
  ) {
    final $$ScheduledTrainingDaysTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.weekStartDate,
          referencedTable: $db.scheduledTrainingDays,
          getReferencedColumn: (t) => t.weekStartDate,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduledTrainingDaysTableFilterComposer(
                $db: $db,
                $table: $db.scheduledTrainingDays,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WeeklyTrainingSchedulesTableOrderingComposer
    extends Composer<_$AppDatabase, $WeeklyTrainingSchedulesTable> {
  $$WeeklyTrainingSchedulesTableOrderingComposer({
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

class $$WeeklyTrainingSchedulesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeeklyTrainingSchedulesTable> {
  $$WeeklyTrainingSchedulesTableAnnotationComposer({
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

  Expression<T> scheduledTrainingDaysRefs<T extends Object>(
    Expression<T> Function($$ScheduledTrainingDaysTableAnnotationComposer a) f,
  ) {
    final $$ScheduledTrainingDaysTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.weekStartDate,
          referencedTable: $db.scheduledTrainingDays,
          getReferencedColumn: (t) => t.weekStartDate,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$ScheduledTrainingDaysTableAnnotationComposer(
                $db: $db,
                $table: $db.scheduledTrainingDays,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$WeeklyTrainingSchedulesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeeklyTrainingSchedulesTable,
          WeeklyTrainingScheduleRow,
          $$WeeklyTrainingSchedulesTableFilterComposer,
          $$WeeklyTrainingSchedulesTableOrderingComposer,
          $$WeeklyTrainingSchedulesTableAnnotationComposer,
          $$WeeklyTrainingSchedulesTableCreateCompanionBuilder,
          $$WeeklyTrainingSchedulesTableUpdateCompanionBuilder,
          (WeeklyTrainingScheduleRow, $$WeeklyTrainingSchedulesTableReferences),
          WeeklyTrainingScheduleRow,
          PrefetchHooks Function({bool scheduledTrainingDaysRefs})
        > {
  $$WeeklyTrainingSchedulesTableTableManager(
    _$AppDatabase db,
    $WeeklyTrainingSchedulesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeeklyTrainingSchedulesTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$WeeklyTrainingSchedulesTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$WeeklyTrainingSchedulesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> weekStartDate = const Value.absent(),
                Value<int> trainingCount = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeeklyTrainingSchedulesCompanion(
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
              }) => WeeklyTrainingSchedulesCompanion.insert(
                weekStartDate: weekStartDate,
                trainingCount: trainingCount,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $WeeklyTrainingSchedulesTable,
                    WeeklyTrainingScheduleRow
                  >(table),
                  $$WeeklyTrainingSchedulesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({scheduledTrainingDaysRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (scheduledTrainingDaysRefs) db.scheduledTrainingDays,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (scheduledTrainingDaysRefs)
                    await $_getPrefetchedDataByColumns<
                      WeeklyTrainingScheduleRow,
                      $WeeklyTrainingSchedulesTable,
                      ScheduledTrainingDayRow,
                      $ScheduledTrainingDaysTable
                    >(
                      currentTable: table,
                      referencedTable: $$WeeklyTrainingSchedulesTableReferences
                          ._scheduledTrainingDaysRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$WeeklyTrainingSchedulesTableReferences(
                            db,
                            table,
                            p0,
                          ).scheduledTrainingDaysRefs,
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

typedef $$WeeklyTrainingSchedulesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeeklyTrainingSchedulesTable,
      WeeklyTrainingScheduleRow,
      $$WeeklyTrainingSchedulesTableFilterComposer,
      $$WeeklyTrainingSchedulesTableOrderingComposer,
      $$WeeklyTrainingSchedulesTableAnnotationComposer,
      $$WeeklyTrainingSchedulesTableCreateCompanionBuilder,
      $$WeeklyTrainingSchedulesTableUpdateCompanionBuilder,
      (WeeklyTrainingScheduleRow, $$WeeklyTrainingSchedulesTableReferences),
      WeeklyTrainingScheduleRow,
      PrefetchHooks Function({bool scheduledTrainingDaysRefs})
    >;
typedef $$ScheduledTrainingDaysTableCreateCompanionBuilder =
    ScheduledTrainingDaysCompanion Function({
      required DateTime weekStartDate,
      required int weekday,
      required int startMinuteOfDay,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ScheduledTrainingDaysTableUpdateCompanionBuilder =
    ScheduledTrainingDaysCompanion Function({
      Value<DateTime> weekStartDate,
      Value<int> weekday,
      Value<int> startMinuteOfDay,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ScheduledTrainingDaysTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $ScheduledTrainingDaysTable,
          ScheduledTrainingDayRow
        > {
  $$ScheduledTrainingDaysTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $WeeklyTrainingSchedulesTable _weekStartDateTable(_$AppDatabase db) =>
      db.weeklyTrainingSchedules.createAlias(
        'scheduled_training_days__week_start_date__weekly_training_schedules__week_start_date',
      );

  $$WeeklyTrainingSchedulesTableProcessedTableManager get weekStartDate {
    final $_column = $_itemColumn<String>('week_start_date')!;

    final manager = $$WeeklyTrainingSchedulesTableTableManager(
      $_db,
      $_db.weeklyTrainingSchedules,
    ).filter((f) => f.weekStartDate.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_weekStartDateTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ScheduledTrainingDaysTableFilterComposer
    extends Composer<_$AppDatabase, $ScheduledTrainingDaysTable> {
  $$ScheduledTrainingDaysTableFilterComposer({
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

  $$WeeklyTrainingSchedulesTableFilterComposer get weekStartDate {
    final $$WeeklyTrainingSchedulesTableFilterComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.weekStartDate,
          referencedTable: $db.weeklyTrainingSchedules,
          getReferencedColumn: (t) => t.weekStartDate,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeeklyTrainingSchedulesTableFilterComposer(
                $db: $db,
                $table: $db.weeklyTrainingSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduledTrainingDaysTableOrderingComposer
    extends Composer<_$AppDatabase, $ScheduledTrainingDaysTable> {
  $$ScheduledTrainingDaysTableOrderingComposer({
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

  $$WeeklyTrainingSchedulesTableOrderingComposer get weekStartDate {
    final $$WeeklyTrainingSchedulesTableOrderingComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.weekStartDate,
          referencedTable: $db.weeklyTrainingSchedules,
          getReferencedColumn: (t) => t.weekStartDate,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeeklyTrainingSchedulesTableOrderingComposer(
                $db: $db,
                $table: $db.weeklyTrainingSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduledTrainingDaysTableAnnotationComposer
    extends Composer<_$AppDatabase, $ScheduledTrainingDaysTable> {
  $$ScheduledTrainingDaysTableAnnotationComposer({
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

  $$WeeklyTrainingSchedulesTableAnnotationComposer get weekStartDate {
    final $$WeeklyTrainingSchedulesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.weekStartDate,
          referencedTable: $db.weeklyTrainingSchedules,
          getReferencedColumn: (t) => t.weekStartDate,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$WeeklyTrainingSchedulesTableAnnotationComposer(
                $db: $db,
                $table: $db.weeklyTrainingSchedules,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return composer;
  }
}

class $$ScheduledTrainingDaysTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ScheduledTrainingDaysTable,
          ScheduledTrainingDayRow,
          $$ScheduledTrainingDaysTableFilterComposer,
          $$ScheduledTrainingDaysTableOrderingComposer,
          $$ScheduledTrainingDaysTableAnnotationComposer,
          $$ScheduledTrainingDaysTableCreateCompanionBuilder,
          $$ScheduledTrainingDaysTableUpdateCompanionBuilder,
          (ScheduledTrainingDayRow, $$ScheduledTrainingDaysTableReferences),
          ScheduledTrainingDayRow,
          PrefetchHooks Function({bool weekStartDate})
        > {
  $$ScheduledTrainingDaysTableTableManager(
    _$AppDatabase db,
    $ScheduledTrainingDaysTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ScheduledTrainingDaysTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$ScheduledTrainingDaysTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$ScheduledTrainingDaysTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> weekStartDate = const Value.absent(),
                Value<int> weekday = const Value.absent(),
                Value<int> startMinuteOfDay = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ScheduledTrainingDaysCompanion(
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
              }) => ScheduledTrainingDaysCompanion.insert(
                weekStartDate: weekStartDate,
                weekday: weekday,
                startMinuteOfDay: startMinuteOfDay,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $ScheduledTrainingDaysTable,
                    ScheduledTrainingDayRow
                  >(table),
                  $$ScheduledTrainingDaysTableReferences(db, table, e),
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
                        referencedTable: $$ScheduledTrainingDaysTableReferences
                            ._weekStartDateTable(db),
                        referencedColumn: $$ScheduledTrainingDaysTableReferences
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

typedef $$ScheduledTrainingDaysTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ScheduledTrainingDaysTable,
      ScheduledTrainingDayRow,
      $$ScheduledTrainingDaysTableFilterComposer,
      $$ScheduledTrainingDaysTableOrderingComposer,
      $$ScheduledTrainingDaysTableAnnotationComposer,
      $$ScheduledTrainingDaysTableCreateCompanionBuilder,
      $$ScheduledTrainingDaysTableUpdateCompanionBuilder,
      (ScheduledTrainingDayRow, $$ScheduledTrainingDaysTableReferences),
      ScheduledTrainingDayRow,
      PrefetchHooks Function({bool weekStartDate})
    >;
typedef $$TrainingLogsTableCreateCompanionBuilder =
    TrainingLogsCompanion Function({
      required String id,
      required DateTime trainingDate,
      required String status,
      Value<DateTime?> startedAt,
      Value<DateTime?> finishedAt,
      Value<String?> planId,
      Value<String?> openExerciseId,
      Value<bool> isExtra,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$TrainingLogsTableUpdateCompanionBuilder =
    TrainingLogsCompanion Function({
      Value<String> id,
      Value<DateTime> trainingDate,
      Value<String> status,
      Value<DateTime?> startedAt,
      Value<DateTime?> finishedAt,
      Value<String?> planId,
      Value<String?> openExerciseId,
      Value<bool> isExtra,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TrainingLogsTableReferences
    extends BaseReferences<_$AppDatabase, $TrainingLogsTable, TrainingLogRow> {
  $$TrainingLogsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$TrainingSetsLogTable, List<TrainingSetsLogRow>>
  _trainingSetsLogRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trainingSetsLog,
    aliasName: 'training_logs__id__training_sets_log__training_log_id',
  );

  $$TrainingSetsLogTableProcessedTableManager get trainingSetsLogRefs {
    final manager = $$TrainingSetsLogTableTableManager(
      $_db,
      $_db.trainingSetsLog,
    ).filter((f) => f.trainingLogId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _trainingSetsLogRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingLogsTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingLogsTable> {
  $$TrainingLogsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get trainingDate =>
      $composableBuilder(
        column: $table.trainingDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get openExerciseId => $composableBuilder(
    column: $table.openExerciseId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> trainingSetsLogRefs(
    Expression<bool> Function($$TrainingSetsLogTableFilterComposer f) f,
  ) {
    final $$TrainingSetsLogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trainingSetsLog,
      getReferencedColumn: (t) => t.trainingLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSetsLogTableFilterComposer(
            $db: $db,
            $table: $db.trainingSetsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingLogsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingLogsTable> {
  $$TrainingLogsTableOrderingComposer({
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

  ColumnOrderings<String> get trainingDate => $composableBuilder(
    column: $table.trainingDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get status => $composableBuilder(
    column: $table.status,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get startedAt => $composableBuilder(
    column: $table.startedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get planId => $composableBuilder(
    column: $table.planId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get openExerciseId => $composableBuilder(
    column: $table.openExerciseId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get isExtra => $composableBuilder(
    column: $table.isExtra,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingLogsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingLogsTable> {
  $$TrainingLogsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get trainingDate =>
      $composableBuilder(
        column: $table.trainingDate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get status =>
      $composableBuilder(column: $table.status, builder: (column) => column);

  GeneratedColumn<DateTime> get startedAt =>
      $composableBuilder(column: $table.startedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get finishedAt => $composableBuilder(
    column: $table.finishedAt,
    builder: (column) => column,
  );

  GeneratedColumn<String> get planId =>
      $composableBuilder(column: $table.planId, builder: (column) => column);

  GeneratedColumn<String> get openExerciseId => $composableBuilder(
    column: $table.openExerciseId,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get isExtra =>
      $composableBuilder(column: $table.isExtra, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> trainingSetsLogRefs<T extends Object>(
    Expression<T> Function($$TrainingSetsLogTableAnnotationComposer a) f,
  ) {
    final $$TrainingSetsLogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trainingSetsLog,
      getReferencedColumn: (t) => t.trainingLogId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSetsLogTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingSetsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingLogsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingLogsTable,
          TrainingLogRow,
          $$TrainingLogsTableFilterComposer,
          $$TrainingLogsTableOrderingComposer,
          $$TrainingLogsTableAnnotationComposer,
          $$TrainingLogsTableCreateCompanionBuilder,
          $$TrainingLogsTableUpdateCompanionBuilder,
          (TrainingLogRow, $$TrainingLogsTableReferences),
          TrainingLogRow,
          PrefetchHooks Function({bool trainingSetsLogRefs})
        > {
  $$TrainingLogsTableTableManager(_$AppDatabase db, $TrainingLogsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingLogsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingLogsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingLogsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> trainingDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<String?> planId = const Value.absent(),
                Value<String?> openExerciseId = const Value.absent(),
                Value<bool> isExtra = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingLogsCompanion(
                id: id,
                trainingDate: trainingDate,
                status: status,
                startedAt: startedAt,
                finishedAt: finishedAt,
                planId: planId,
                openExerciseId: openExerciseId,
                isExtra: isExtra,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime trainingDate,
                required String status,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<String?> planId = const Value.absent(),
                Value<String?> openExerciseId = const Value.absent(),
                Value<bool> isExtra = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingLogsCompanion.insert(
                id: id,
                trainingDate: trainingDate,
                status: status,
                startedAt: startedAt,
                finishedAt: finishedAt,
                planId: planId,
                openExerciseId: openExerciseId,
                isExtra: isExtra,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingLogsTable, TrainingLogRow>(table),
                  $$TrainingLogsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({trainingSetsLogRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (trainingSetsLogRefs) db.trainingSetsLog,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (trainingSetsLogRefs)
                    await $_getPrefetchedDataByColumns<
                      TrainingLogRow,
                      $TrainingLogsTable,
                      TrainingSetsLogRow,
                      $TrainingSetsLogTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingLogsTableReferences
                          ._trainingSetsLogRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingLogsTableReferences(
                            db,
                            table,
                            p0,
                          ).trainingSetsLogRefs,
                      currentColumn: 'id',
                      referencedColumn: 'training_log_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingLogsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingLogsTable,
      TrainingLogRow,
      $$TrainingLogsTableFilterComposer,
      $$TrainingLogsTableOrderingComposer,
      $$TrainingLogsTableAnnotationComposer,
      $$TrainingLogsTableCreateCompanionBuilder,
      $$TrainingLogsTableUpdateCompanionBuilder,
      (TrainingLogRow, $$TrainingLogsTableReferences),
      TrainingLogRow,
      PrefetchHooks Function({bool trainingSetsLogRefs})
    >;
typedef $$TrainingPlansTableCreateCompanionBuilder =
    TrainingPlansCompanion Function({
      required String id,
      required String focus,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$TrainingPlansTableUpdateCompanionBuilder =
    TrainingPlansCompanion Function({
      Value<String> id,
      Value<String> focus,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TrainingPlansTableReferences
    extends
        BaseReferences<_$AppDatabase, $TrainingPlansTable, TrainingPlanRow> {
  $$TrainingPlansTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static MultiTypedResultKey<$PlanExercisesTable, List<PlanExerciseRow>>
  _planExercisesRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.planExercises,
    aliasName: 'training_plans__id__plan_exercises__plan_id',
  );

  $$PlanExercisesTableProcessedTableManager get planExercisesRefs {
    final manager = $$PlanExercisesTableTableManager(
      $_db,
      $_db.planExercises,
    ).filter((f) => f.planId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_planExercisesRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$TrainingPlansTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingPlansTable> {
  $$TrainingPlansTableFilterComposer({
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

  ColumnFilters<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> planExercisesRefs(
    Expression<bool> Function($$PlanExercisesTableFilterComposer f) f,
  ) {
    final $$PlanExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableFilterComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingPlansTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingPlansTable> {
  $$TrainingPlansTableOrderingComposer({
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

  ColumnOrderings<String> get focus => $composableBuilder(
    column: $table.focus,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingPlansTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingPlansTable> {
  $$TrainingPlansTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get focus =>
      $composableBuilder(column: $table.focus, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> planExercisesRefs<T extends Object>(
    Expression<T> Function($$PlanExercisesTableAnnotationComposer a) f,
  ) {
    final $$PlanExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.planId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$TrainingPlansTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingPlansTable,
          TrainingPlanRow,
          $$TrainingPlansTableFilterComposer,
          $$TrainingPlansTableOrderingComposer,
          $$TrainingPlansTableAnnotationComposer,
          $$TrainingPlansTableCreateCompanionBuilder,
          $$TrainingPlansTableUpdateCompanionBuilder,
          (TrainingPlanRow, $$TrainingPlansTableReferences),
          TrainingPlanRow,
          PrefetchHooks Function({bool planExercisesRefs})
        > {
  $$TrainingPlansTableTableManager(_$AppDatabase db, $TrainingPlansTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingPlansTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingPlansTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingPlansTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> focus = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingPlansCompanion(
                id: id,
                focus: focus,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String focus,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingPlansCompanion.insert(
                id: id,
                focus: focus,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingPlansTable, TrainingPlanRow>(table),
                  $$TrainingPlansTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({planExercisesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (planExercisesRefs) db.planExercises,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (planExercisesRefs)
                    await $_getPrefetchedDataByColumns<
                      TrainingPlanRow,
                      $TrainingPlansTable,
                      PlanExerciseRow,
                      $PlanExercisesTable
                    >(
                      currentTable: table,
                      referencedTable: $$TrainingPlansTableReferences
                          ._planExercisesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$TrainingPlansTableReferences(
                            db,
                            table,
                            p0,
                          ).planExercisesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'plan_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$TrainingPlansTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingPlansTable,
      TrainingPlanRow,
      $$TrainingPlansTableFilterComposer,
      $$TrainingPlansTableOrderingComposer,
      $$TrainingPlansTableAnnotationComposer,
      $$TrainingPlansTableCreateCompanionBuilder,
      $$TrainingPlansTableUpdateCompanionBuilder,
      (TrainingPlanRow, $$TrainingPlansTableReferences),
      TrainingPlanRow,
      PrefetchHooks Function({bool planExercisesRefs})
    >;
typedef $$PlanExercisesTableCreateCompanionBuilder =
    PlanExercisesCompanion Function({
      required String id,
      required String planId,
      required int position,
      required String name,
      required int sets,
      required String reps,
      required String howTo,
      Value<String?> videoUrl,
      required int restSeconds,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$PlanExercisesTableUpdateCompanionBuilder =
    PlanExercisesCompanion Function({
      Value<String> id,
      Value<String> planId,
      Value<int> position,
      Value<String> name,
      Value<int> sets,
      Value<String> reps,
      Value<String> howTo,
      Value<String?> videoUrl,
      Value<int> restSeconds,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$PlanExercisesTableReferences
    extends
        BaseReferences<_$AppDatabase, $PlanExercisesTable, PlanExerciseRow> {
  $$PlanExercisesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrainingPlansTable _planIdTable(_$AppDatabase db) => db.trainingPlans
      .createAlias('plan_exercises__plan_id__training_plans__id');

  $$TrainingPlansTableProcessedTableManager get planId {
    final $_column = $_itemColumn<String>('plan_id')!;

    final manager = $$TrainingPlansTableTableManager(
      $_db,
      $_db.trainingPlans,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_planIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static MultiTypedResultKey<$TrainingSetsLogTable, List<TrainingSetsLogRow>>
  _trainingSetsLogRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.trainingSetsLog,
    aliasName: 'plan_exercises__id__training_sets_log__exercise_id',
  );

  $$TrainingSetsLogTableProcessedTableManager get trainingSetsLogRefs {
    final manager = $$TrainingSetsLogTableTableManager(
      $_db,
      $_db.trainingSetsLog,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _trainingSetsLogRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }

  static MultiTypedResultKey<$ExercisePhotosTable, List<ExercisePhotoRow>>
  _exercisePhotosRefsTable(_$AppDatabase db) => MultiTypedResultKey.fromTable(
    db.exercisePhotos,
    aliasName: 'plan_exercises__id__exercise_photos__exercise_id',
  );

  $$ExercisePhotosTableProcessedTableManager get exercisePhotosRefs {
    final manager = $$ExercisePhotosTableTableManager(
      $_db,
      $_db.exercisePhotos,
    ).filter((f) => f.exerciseId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_exercisePhotosRefsTable($_db));
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$PlanExercisesTableFilterComposer
    extends Composer<_$AppDatabase, $PlanExercisesTable> {
  $$PlanExercisesTableFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get howTo => $composableBuilder(
    column: $table.howTo,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingPlansTableFilterComposer get planId {
    final $$TrainingPlansTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.trainingPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingPlansTableFilterComposer(
            $db: $db,
            $table: $db.trainingPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<bool> trainingSetsLogRefs(
    Expression<bool> Function($$TrainingSetsLogTableFilterComposer f) f,
  ) {
    final $$TrainingSetsLogTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trainingSetsLog,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSetsLogTableFilterComposer(
            $db: $db,
            $table: $db.trainingSetsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<bool> exercisePhotosRefs(
    Expression<bool> Function($$ExercisePhotosTableFilterComposer f) f,
  ) {
    final $$ExercisePhotosTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercisePhotos,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisePhotosTableFilterComposer(
            $db: $db,
            $table: $db.exercisePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanExercisesTableOrderingComposer
    extends Composer<_$AppDatabase, $PlanExercisesTable> {
  $$PlanExercisesTableOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get sets => $composableBuilder(
    column: $table.sets,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get howTo => $composableBuilder(
    column: $table.howTo,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get videoUrl => $composableBuilder(
    column: $table.videoUrl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingPlansTableOrderingComposer get planId {
    final $$TrainingPlansTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.trainingPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingPlansTableOrderingComposer(
            $db: $db,
            $table: $db.trainingPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$PlanExercisesTableAnnotationComposer
    extends Composer<_$AppDatabase, $PlanExercisesTable> {
  $$PlanExercisesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<int> get sets =>
      $composableBuilder(column: $table.sets, builder: (column) => column);

  GeneratedColumn<String> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<String> get howTo =>
      $composableBuilder(column: $table.howTo, builder: (column) => column);

  GeneratedColumn<String> get videoUrl =>
      $composableBuilder(column: $table.videoUrl, builder: (column) => column);

  GeneratedColumn<int> get restSeconds => $composableBuilder(
    column: $table.restSeconds,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TrainingPlansTableAnnotationComposer get planId {
    final $$TrainingPlansTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.planId,
      referencedTable: $db.trainingPlans,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingPlansTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingPlans,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  Expression<T> trainingSetsLogRefs<T extends Object>(
    Expression<T> Function($$TrainingSetsLogTableAnnotationComposer a) f,
  ) {
    final $$TrainingSetsLogTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.trainingSetsLog,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingSetsLogTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingSetsLog,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }

  Expression<T> exercisePhotosRefs<T extends Object>(
    Expression<T> Function($$ExercisePhotosTableAnnotationComposer a) f,
  ) {
    final $$ExercisePhotosTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.exercisePhotos,
      getReferencedColumn: (t) => t.exerciseId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$ExercisePhotosTableAnnotationComposer(
            $db: $db,
            $table: $db.exercisePhotos,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$PlanExercisesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $PlanExercisesTable,
          PlanExerciseRow,
          $$PlanExercisesTableFilterComposer,
          $$PlanExercisesTableOrderingComposer,
          $$PlanExercisesTableAnnotationComposer,
          $$PlanExercisesTableCreateCompanionBuilder,
          $$PlanExercisesTableUpdateCompanionBuilder,
          (PlanExerciseRow, $$PlanExercisesTableReferences),
          PlanExerciseRow,
          PrefetchHooks Function({
            bool planId,
            bool trainingSetsLogRefs,
            bool exercisePhotosRefs,
          })
        > {
  $$PlanExercisesTableTableManager(_$AppDatabase db, $PlanExercisesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$PlanExercisesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$PlanExercisesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$PlanExercisesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> planId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<int> sets = const Value.absent(),
                Value<String> reps = const Value.absent(),
                Value<String> howTo = const Value.absent(),
                Value<String?> videoUrl = const Value.absent(),
                Value<int> restSeconds = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanExercisesCompanion(
                id: id,
                planId: planId,
                position: position,
                name: name,
                sets: sets,
                reps: reps,
                howTo: howTo,
                videoUrl: videoUrl,
                restSeconds: restSeconds,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String planId,
                required int position,
                required String name,
                required int sets,
                required String reps,
                required String howTo,
                Value<String?> videoUrl = const Value.absent(),
                required int restSeconds,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => PlanExercisesCompanion.insert(
                id: id,
                planId: planId,
                position: position,
                name: name,
                sets: sets,
                reps: reps,
                howTo: howTo,
                videoUrl: videoUrl,
                restSeconds: restSeconds,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$PlanExercisesTable, PlanExerciseRow>(table),
                  $$PlanExercisesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback:
              ({
                planId = false,
                trainingSetsLogRefs = false,
                exercisePhotosRefs = false,
              }) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
                    if (trainingSetsLogRefs) db.trainingSetsLog,
                    if (exercisePhotosRefs) db.exercisePhotos,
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
                        if (planId) {
                          state = state.withJoin(
                            currentTable: table,
                            currentColumn: table.planId,
                            referencedTable: $$PlanExercisesTableReferences
                                ._planIdTable(db),
                            referencedColumn: $$PlanExercisesTableReferences
                                ._planIdTable(db)
                                .id,
                          ) as T;
                        }

                        return state;
                      },
                  getPrefetchedDataCallback: (items) async {
                    return [
                      if (trainingSetsLogRefs)
                        await $_getPrefetchedDataByColumns<
                          PlanExerciseRow,
                          $PlanExercisesTable,
                          TrainingSetsLogRow,
                          $TrainingSetsLogTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlanExercisesTableReferences
                              ._trainingSetsLogRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlanExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).trainingSetsLogRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                      if (exercisePhotosRefs)
                        await $_getPrefetchedDataByColumns<
                          PlanExerciseRow,
                          $PlanExercisesTable,
                          ExercisePhotoRow,
                          $ExercisePhotosTable
                        >(
                          currentTable: table,
                          referencedTable: $$PlanExercisesTableReferences
                              ._exercisePhotosRefsTable(db),
                          managerFromTypedResult: (p0) =>
                              $$PlanExercisesTableReferences(
                                db,
                                table,
                                p0,
                              ).exercisePhotosRefs,
                          currentColumn: 'id',
                          referencedColumn: 'exercise_id',
                          typedResults: items,
                        ),
                    ];
                  },
                );
              },
        ),
      );
}

typedef $$PlanExercisesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $PlanExercisesTable,
      PlanExerciseRow,
      $$PlanExercisesTableFilterComposer,
      $$PlanExercisesTableOrderingComposer,
      $$PlanExercisesTableAnnotationComposer,
      $$PlanExercisesTableCreateCompanionBuilder,
      $$PlanExercisesTableUpdateCompanionBuilder,
      (PlanExerciseRow, $$PlanExercisesTableReferences),
      PlanExerciseRow,
      PrefetchHooks Function({
        bool planId,
        bool trainingSetsLogRefs,
        bool exercisePhotosRefs,
      })
    >;
typedef $$TrainingSetsLogTableCreateCompanionBuilder =
    TrainingSetsLogCompanion Function({
      required String trainingLogId,
      required String exerciseId,
      required int position,
      required int weightGrams,
      required int reps,
      Value<String?> rating,
      required DateTime savedAt,
      Value<DateTime?> restEndsAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$TrainingSetsLogTableUpdateCompanionBuilder =
    TrainingSetsLogCompanion Function({
      Value<String> trainingLogId,
      Value<String> exerciseId,
      Value<int> position,
      Value<int> weightGrams,
      Value<int> reps,
      Value<String?> rating,
      Value<DateTime> savedAt,
      Value<DateTime?> restEndsAt,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$TrainingSetsLogTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $TrainingSetsLogTable,
          TrainingSetsLogRow
        > {
  $$TrainingSetsLogTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $TrainingLogsTable _trainingLogIdTable(_$AppDatabase db) => db
      .trainingLogs
      .createAlias('training_sets_log__training_log_id__training_logs__id');

  $$TrainingLogsTableProcessedTableManager get trainingLogId {
    final $_column = $_itemColumn<String>('training_log_id')!;

    final manager = $$TrainingLogsTableTableManager(
      $_db,
      $_db.trainingLogs,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_trainingLogIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }

  static $PlanExercisesTable _exerciseIdTable(_$AppDatabase db) => db
      .planExercises
      .createAlias('training_sets_log__exercise_id__plan_exercises__id');

  $$PlanExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$PlanExercisesTableTableManager(
      $_db,
      $_db.planExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$TrainingSetsLogTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingSetsLogTable> {
  $$TrainingSetsLogTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get restEndsAt => $composableBuilder(
    column: $table.restEndsAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$TrainingLogsTableFilterComposer get trainingLogId {
    final $$TrainingLogsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trainingLogId,
      referencedTable: $db.trainingLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingLogsTableFilterComposer(
            $db: $db,
            $table: $db.trainingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanExercisesTableFilterComposer get exerciseId {
    final $$PlanExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableFilterComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingSetsLogTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingSetsLogTable> {
  $$TrainingSetsLogTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reps => $composableBuilder(
    column: $table.reps,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get savedAt => $composableBuilder(
    column: $table.savedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get restEndsAt => $composableBuilder(
    column: $table.restEndsAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$TrainingLogsTableOrderingComposer get trainingLogId {
    final $$TrainingLogsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trainingLogId,
      referencedTable: $db.trainingLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingLogsTableOrderingComposer(
            $db: $db,
            $table: $db.trainingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanExercisesTableOrderingComposer get exerciseId {
    final $$PlanExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingSetsLogTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingSetsLogTable> {
  $$TrainingSetsLogTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get reps =>
      $composableBuilder(column: $table.reps, builder: (column) => column);

  GeneratedColumn<String> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<DateTime> get savedAt =>
      $composableBuilder(column: $table.savedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get restEndsAt => $composableBuilder(
    column: $table.restEndsAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$TrainingLogsTableAnnotationComposer get trainingLogId {
    final $$TrainingLogsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.trainingLogId,
      referencedTable: $db.trainingLogs,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$TrainingLogsTableAnnotationComposer(
            $db: $db,
            $table: $db.trainingLogs,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }

  $$PlanExercisesTableAnnotationComposer get exerciseId {
    final $$PlanExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$TrainingSetsLogTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingSetsLogTable,
          TrainingSetsLogRow,
          $$TrainingSetsLogTableFilterComposer,
          $$TrainingSetsLogTableOrderingComposer,
          $$TrainingSetsLogTableAnnotationComposer,
          $$TrainingSetsLogTableCreateCompanionBuilder,
          $$TrainingSetsLogTableUpdateCompanionBuilder,
          (TrainingSetsLogRow, $$TrainingSetsLogTableReferences),
          TrainingSetsLogRow,
          PrefetchHooks Function({bool trainingLogId, bool exerciseId})
        > {
  $$TrainingSetsLogTableTableManager(
    _$AppDatabase db,
    $TrainingSetsLogTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingSetsLogTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingSetsLogTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingSetsLogTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> trainingLogId = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<int> weightGrams = const Value.absent(),
                Value<int> reps = const Value.absent(),
                Value<String?> rating = const Value.absent(),
                Value<DateTime> savedAt = const Value.absent(),
                Value<DateTime?> restEndsAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingSetsLogCompanion(
                trainingLogId: trainingLogId,
                exerciseId: exerciseId,
                position: position,
                weightGrams: weightGrams,
                reps: reps,
                rating: rating,
                savedAt: savedAt,
                restEndsAt: restEndsAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String trainingLogId,
                required String exerciseId,
                required int position,
                required int weightGrams,
                required int reps,
                Value<String?> rating = const Value.absent(),
                required DateTime savedAt,
                Value<DateTime?> restEndsAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingSetsLogCompanion.insert(
                trainingLogId: trainingLogId,
                exerciseId: exerciseId,
                position: position,
                weightGrams: weightGrams,
                reps: reps,
                rating: rating,
                savedAt: savedAt,
                restEndsAt: restEndsAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingSetsLogTable, TrainingSetsLogRow>(table),
                  $$TrainingSetsLogTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({trainingLogId = false, exerciseId = false}) {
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
                    if (trainingLogId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.trainingLogId,
                        referencedTable: $$TrainingSetsLogTableReferences
                            ._trainingLogIdTable(db),
                        referencedColumn: $$TrainingSetsLogTableReferences
                            ._trainingLogIdTable(db)
                            .id,
                      ) as T;
                    }
                    if (exerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exerciseId,
                        referencedTable: $$TrainingSetsLogTableReferences
                            ._exerciseIdTable(db),
                        referencedColumn: $$TrainingSetsLogTableReferences
                            ._exerciseIdTable(db)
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

typedef $$TrainingSetsLogTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingSetsLogTable,
      TrainingSetsLogRow,
      $$TrainingSetsLogTableFilterComposer,
      $$TrainingSetsLogTableOrderingComposer,
      $$TrainingSetsLogTableAnnotationComposer,
      $$TrainingSetsLogTableCreateCompanionBuilder,
      $$TrainingSetsLogTableUpdateCompanionBuilder,
      (TrainingSetsLogRow, $$TrainingSetsLogTableReferences),
      TrainingSetsLogRow,
      PrefetchHooks Function({bool trainingLogId, bool exerciseId})
    >;
typedef $$ExercisePhotosTableCreateCompanionBuilder =
    ExercisePhotosCompanion Function({
      required String id,
      required String exerciseId,
      required int position,
      required String caption,
      required Uint8List image,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ExercisePhotosTableUpdateCompanionBuilder =
    ExercisePhotosCompanion Function({
      Value<String> id,
      Value<String> exerciseId,
      Value<int> position,
      Value<String> caption,
      Value<Uint8List> image,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$ExercisePhotosTableReferences
    extends
        BaseReferences<_$AppDatabase, $ExercisePhotosTable, ExercisePhotoRow> {
  $$ExercisePhotosTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $PlanExercisesTable _exerciseIdTable(_$AppDatabase db) => db
      .planExercises
      .createAlias('exercise_photos__exercise_id__plan_exercises__id');

  $$PlanExercisesTableProcessedTableManager get exerciseId {
    final $_column = $_itemColumn<String>('exercise_id')!;

    final manager = $$PlanExercisesTableTableManager(
      $_db,
      $_db.planExercises,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_exerciseIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$ExercisePhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ExercisePhotosTable> {
  $$ExercisePhotosTableFilterComposer({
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

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$PlanExercisesTableFilterComposer get exerciseId {
    final $$PlanExercisesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableFilterComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisePhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ExercisePhotosTable> {
  $$ExercisePhotosTableOrderingComposer({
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

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get caption => $composableBuilder(
    column: $table.caption,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$PlanExercisesTableOrderingComposer get exerciseId {
    final $$PlanExercisesTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableOrderingComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisePhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ExercisePhotosTable> {
  $$ExercisePhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<String> get caption =>
      $composableBuilder(column: $table.caption, builder: (column) => column);

  GeneratedColumn<Uint8List> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$PlanExercisesTableAnnotationComposer get exerciseId {
    final $$PlanExercisesTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.exerciseId,
      referencedTable: $db.planExercises,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$PlanExercisesTableAnnotationComposer(
            $db: $db,
            $table: $db.planExercises,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$ExercisePhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ExercisePhotosTable,
          ExercisePhotoRow,
          $$ExercisePhotosTableFilterComposer,
          $$ExercisePhotosTableOrderingComposer,
          $$ExercisePhotosTableAnnotationComposer,
          $$ExercisePhotosTableCreateCompanionBuilder,
          $$ExercisePhotosTableUpdateCompanionBuilder,
          (ExercisePhotoRow, $$ExercisePhotosTableReferences),
          ExercisePhotoRow,
          PrefetchHooks Function({bool exerciseId})
        > {
  $$ExercisePhotosTableTableManager(
    _$AppDatabase db,
    $ExercisePhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ExercisePhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ExercisePhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ExercisePhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> exerciseId = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<String> caption = const Value.absent(),
                Value<Uint8List> image = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisePhotosCompanion(
                id: id,
                exerciseId: exerciseId,
                position: position,
                caption: caption,
                image: image,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String exerciseId,
                required int position,
                required String caption,
                required Uint8List image,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ExercisePhotosCompanion.insert(
                id: id,
                exerciseId: exerciseId,
                position: position,
                caption: caption,
                image: image,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ExercisePhotosTable, ExercisePhotoRow>(table),
                  $$ExercisePhotosTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({exerciseId = false}) {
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
                    if (exerciseId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.exerciseId,
                        referencedTable: $$ExercisePhotosTableReferences
                            ._exerciseIdTable(db),
                        referencedColumn: $$ExercisePhotosTableReferences
                            ._exerciseIdTable(db)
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

typedef $$ExercisePhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ExercisePhotosTable,
      ExercisePhotoRow,
      $$ExercisePhotosTableFilterComposer,
      $$ExercisePhotosTableOrderingComposer,
      $$ExercisePhotosTableAnnotationComposer,
      $$ExercisePhotosTableCreateCompanionBuilder,
      $$ExercisePhotosTableUpdateCompanionBuilder,
      (ExercisePhotoRow, $$ExercisePhotosTableReferences),
      ExercisePhotoRow,
      PrefetchHooks Function({bool exerciseId})
    >;
typedef $$FoodSettingsTableCreateCompanionBuilder =
    FoodSettingsCompanion Function({
      Value<int> id,
      required int caloriesKcal,
      required int proteinGrams,
      required int carbsGrams,
      required int fatGrams,
      required int waterGlasses,
      required int glassMl,
      Value<DateTime> updatedAt,
    });
typedef $$FoodSettingsTableUpdateCompanionBuilder =
    FoodSettingsCompanion Function({
      Value<int> id,
      Value<int> caloriesKcal,
      Value<int> proteinGrams,
      Value<int> carbsGrams,
      Value<int> fatGrams,
      Value<int> waterGlasses,
      Value<int> glassMl,
      Value<DateTime> updatedAt,
    });

class $$FoodSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $FoodSettingsTable> {
  $$FoodSettingsTableFilterComposer({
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

  ColumnFilters<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatGrams => $composableBuilder(
    column: $table.fatGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get glassMl => $composableBuilder(
    column: $table.glassMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$FoodSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $FoodSettingsTable> {
  $$FoodSettingsTableOrderingComposer({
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

  ColumnOrderings<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatGrams => $composableBuilder(
    column: $table.fatGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get glassMl => $composableBuilder(
    column: $table.glassMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$FoodSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $FoodSettingsTable> {
  $$FoodSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatGrams =>
      $composableBuilder(column: $table.fatGrams, builder: (column) => column);

  GeneratedColumn<int> get waterGlasses => $composableBuilder(
    column: $table.waterGlasses,
    builder: (column) => column,
  );

  GeneratedColumn<int> get glassMl =>
      $composableBuilder(column: $table.glassMl, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$FoodSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $FoodSettingsTable,
          FoodSettingsRow,
          $$FoodSettingsTableFilterComposer,
          $$FoodSettingsTableOrderingComposer,
          $$FoodSettingsTableAnnotationComposer,
          $$FoodSettingsTableCreateCompanionBuilder,
          $$FoodSettingsTableUpdateCompanionBuilder,
          (
            FoodSettingsRow,
            BaseReferences<_$AppDatabase, $FoodSettingsTable, FoodSettingsRow>,
          ),
          FoodSettingsRow,
          PrefetchHooks Function()
        > {
  $$FoodSettingsTableTableManager(_$AppDatabase db, $FoodSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$FoodSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$FoodSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$FoodSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<int> caloriesKcal = const Value.absent(),
                Value<int> proteinGrams = const Value.absent(),
                Value<int> carbsGrams = const Value.absent(),
                Value<int> fatGrams = const Value.absent(),
                Value<int> waterGlasses = const Value.absent(),
                Value<int> glassMl = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FoodSettingsCompanion(
                id: id,
                caloriesKcal: caloriesKcal,
                proteinGrams: proteinGrams,
                carbsGrams: carbsGrams,
                fatGrams: fatGrams,
                waterGlasses: waterGlasses,
                glassMl: glassMl,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required int caloriesKcal,
                required int proteinGrams,
                required int carbsGrams,
                required int fatGrams,
                required int waterGlasses,
                required int glassMl,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => FoodSettingsCompanion.insert(
                id: id,
                caloriesKcal: caloriesKcal,
                proteinGrams: proteinGrams,
                carbsGrams: carbsGrams,
                fatGrams: fatGrams,
                waterGlasses: waterGlasses,
                glassMl: glassMl,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$FoodSettingsTable, FoodSettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $FoodSettingsTable,
                    FoodSettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$FoodSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $FoodSettingsTable,
      FoodSettingsRow,
      $$FoodSettingsTableFilterComposer,
      $$FoodSettingsTableOrderingComposer,
      $$FoodSettingsTableAnnotationComposer,
      $$FoodSettingsTableCreateCompanionBuilder,
      $$FoodSettingsTableUpdateCompanionBuilder,
      (
        FoodSettingsRow,
        BaseReferences<_$AppDatabase, $FoodSettingsTable, FoodSettingsRow>,
      ),
      FoodSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$SupplementsTableCreateCompanionBuilder =
    SupplementsCompanion Function({
      required String id,
      required String name,
      required String dose,
      required String shape,
      required String color,
      Value<int?> reminderMinuteOfDay,
      required int position,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SupplementsTableUpdateCompanionBuilder =
    SupplementsCompanion Function({
      Value<String> id,
      Value<String> name,
      Value<String> dose,
      Value<String> shape,
      Value<String> color,
      Value<int?> reminderMinuteOfDay,
      Value<int> position,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SupplementsTableReferences
    extends BaseReferences<_$AppDatabase, $SupplementsTable, SupplementRow> {
  $$SupplementsTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$SupplementIntakesTable, List<SupplementIntakeRow>>
  _supplementIntakesRefsTable(_$AppDatabase db) =>
      MultiTypedResultKey.fromTable(
        db.supplementIntakes,
        aliasName: 'supplements__id__supplement_intakes__supplement_id',
      );

  $$SupplementIntakesTableProcessedTableManager get supplementIntakesRefs {
    final manager = $$SupplementIntakesTableTableManager(
      $_db,
      $_db.supplementIntakes,
    ).filter((f) => f.supplementId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(
      _supplementIntakesRefsTable($_db),
    );
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: cache),
    );
  }
}

class $$SupplementsTableFilterComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableFilterComposer({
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

  ColumnFilters<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get shape => $composableBuilder(
    column: $table.shape,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get reminderMinuteOfDay => $composableBuilder(
    column: $table.reminderMinuteOfDay,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  Expression<bool> supplementIntakesRefs(
    Expression<bool> Function($$SupplementIntakesTableFilterComposer f) f,
  ) {
    final $$SupplementIntakesTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.id,
      referencedTable: $db.supplementIntakes,
      getReferencedColumn: (t) => t.supplementId,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplementIntakesTableFilterComposer(
            $db: $db,
            $table: $db.supplementIntakes,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return f(composer);
  }
}

class $$SupplementsTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableOrderingComposer({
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

  ColumnOrderings<String> get name => $composableBuilder(
    column: $table.name,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get dose => $composableBuilder(
    column: $table.dose,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get shape => $composableBuilder(
    column: $table.shape,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get color => $composableBuilder(
    column: $table.color,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get reminderMinuteOfDay => $composableBuilder(
    column: $table.reminderMinuteOfDay,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SupplementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplementsTable> {
  $$SupplementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get name =>
      $composableBuilder(column: $table.name, builder: (column) => column);

  GeneratedColumn<String> get dose =>
      $composableBuilder(column: $table.dose, builder: (column) => column);

  GeneratedColumn<String> get shape =>
      $composableBuilder(column: $table.shape, builder: (column) => column);

  GeneratedColumn<String> get color =>
      $composableBuilder(column: $table.color, builder: (column) => column);

  GeneratedColumn<int> get reminderMinuteOfDay => $composableBuilder(
    column: $table.reminderMinuteOfDay,
    builder: (column) => column,
  );

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  Expression<T> supplementIntakesRefs<T extends Object>(
    Expression<T> Function($$SupplementIntakesTableAnnotationComposer a) f,
  ) {
    final $$SupplementIntakesTableAnnotationComposer composer =
        $composerBuilder(
          composer: this,
          getCurrentColumn: (t) => t.id,
          referencedTable: $db.supplementIntakes,
          getReferencedColumn: (t) => t.supplementId,
          builder:
              (
                joinBuilder, {
                $addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer,
              }) => $$SupplementIntakesTableAnnotationComposer(
                $db: $db,
                $table: $db.supplementIntakes,
                $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
                joinBuilder: joinBuilder,
                $removeJoinBuilderFromRootComposer:
                    $removeJoinBuilderFromRootComposer,
              ),
        );
    return f(composer);
  }
}

class $$SupplementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplementsTable,
          SupplementRow,
          $$SupplementsTableFilterComposer,
          $$SupplementsTableOrderingComposer,
          $$SupplementsTableAnnotationComposer,
          $$SupplementsTableCreateCompanionBuilder,
          $$SupplementsTableUpdateCompanionBuilder,
          (SupplementRow, $$SupplementsTableReferences),
          SupplementRow,
          PrefetchHooks Function({bool supplementIntakesRefs})
        > {
  $$SupplementsTableTableManager(_$AppDatabase db, $SupplementsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplementsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<String> name = const Value.absent(),
                Value<String> dose = const Value.absent(),
                Value<String> shape = const Value.absent(),
                Value<String> color = const Value.absent(),
                Value<int?> reminderMinuteOfDay = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupplementsCompanion(
                id: id,
                name: name,
                dose: dose,
                shape: shape,
                color: color,
                reminderMinuteOfDay: reminderMinuteOfDay,
                position: position,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required String name,
                required String dose,
                required String shape,
                required String color,
                Value<int?> reminderMinuteOfDay = const Value.absent(),
                required int position,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupplementsCompanion.insert(
                id: id,
                name: name,
                dose: dose,
                shape: shape,
                color: color,
                reminderMinuteOfDay: reminderMinuteOfDay,
                position: position,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SupplementsTable, SupplementRow>(table),
                  $$SupplementsTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({supplementIntakesRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (supplementIntakesRefs) db.supplementIntakes,
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (supplementIntakesRefs)
                    await $_getPrefetchedDataByColumns<
                      SupplementRow,
                      $SupplementsTable,
                      SupplementIntakeRow,
                      $SupplementIntakesTable
                    >(
                      currentTable: table,
                      referencedTable: $$SupplementsTableReferences
                          ._supplementIntakesRefsTable(db),
                      managerFromTypedResult: (p0) =>
                          $$SupplementsTableReferences(
                            db,
                            table,
                            p0,
                          ).supplementIntakesRefs,
                      currentColumn: 'id',
                      referencedColumn: 'supplement_id',
                      typedResults: items,
                    ),
                ];
              },
            );
          },
        ),
      );
}

typedef $$SupplementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplementsTable,
      SupplementRow,
      $$SupplementsTableFilterComposer,
      $$SupplementsTableOrderingComposer,
      $$SupplementsTableAnnotationComposer,
      $$SupplementsTableCreateCompanionBuilder,
      $$SupplementsTableUpdateCompanionBuilder,
      (SupplementRow, $$SupplementsTableReferences),
      SupplementRow,
      PrefetchHooks Function({bool supplementIntakesRefs})
    >;
typedef $$SupplementIntakesTableCreateCompanionBuilder =
    SupplementIntakesCompanion Function({
      required String supplementId,
      required DateTime takenDate,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$SupplementIntakesTableUpdateCompanionBuilder =
    SupplementIntakesCompanion Function({
      Value<String> supplementId,
      Value<DateTime> takenDate,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

final class $$SupplementIntakesTableReferences
    extends
        BaseReferences<
          _$AppDatabase,
          $SupplementIntakesTable,
          SupplementIntakeRow
        > {
  $$SupplementIntakesTableReferences(
    super.$_db,
    super.$_table,
    super.$_typedResult,
  );

  static $SupplementsTable _supplementIdTable(_$AppDatabase db) => db
      .supplements
      .createAlias('supplement_intakes__supplement_id__supplements__id');

  $$SupplementsTableProcessedTableManager get supplementId {
    final $_column = $_itemColumn<String>('supplement_id')!;

    final manager = $$SupplementsTableTableManager(
      $_db,
      $_db.supplements,
    ).filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_supplementIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
      manager.$state.copyWith(prefetchedData: [item]),
    );
  }
}

class $$SupplementIntakesTableFilterComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get takenDate =>
      $composableBuilder(
        column: $table.takenDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );

  $$SupplementsTableFilterComposer get supplementId {
    final $$SupplementsTableFilterComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplementId,
      referencedTable: $db.supplements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplementsTableFilterComposer(
            $db: $db,
            $table: $db.supplements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableOrderingComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get takenDate => $composableBuilder(
    column: $table.takenDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );

  $$SupplementsTableOrderingComposer get supplementId {
    final $$SupplementsTableOrderingComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplementId,
      referencedTable: $db.supplements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplementsTableOrderingComposer(
            $db: $db,
            $table: $db.supplements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SupplementIntakesTable> {
  $$SupplementIntakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get takenDate =>
      $composableBuilder(column: $table.takenDate, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);

  $$SupplementsTableAnnotationComposer get supplementId {
    final $$SupplementsTableAnnotationComposer composer = $composerBuilder(
      composer: this,
      getCurrentColumn: (t) => t.supplementId,
      referencedTable: $db.supplements,
      getReferencedColumn: (t) => t.id,
      builder:
          (
            joinBuilder, {
            $addJoinBuilderToRootComposer,
            $removeJoinBuilderFromRootComposer,
          }) => $$SupplementsTableAnnotationComposer(
            $db: $db,
            $table: $db.supplements,
            $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
            joinBuilder: joinBuilder,
            $removeJoinBuilderFromRootComposer:
                $removeJoinBuilderFromRootComposer,
          ),
    );
    return composer;
  }
}

class $$SupplementIntakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SupplementIntakesTable,
          SupplementIntakeRow,
          $$SupplementIntakesTableFilterComposer,
          $$SupplementIntakesTableOrderingComposer,
          $$SupplementIntakesTableAnnotationComposer,
          $$SupplementIntakesTableCreateCompanionBuilder,
          $$SupplementIntakesTableUpdateCompanionBuilder,
          (SupplementIntakeRow, $$SupplementIntakesTableReferences),
          SupplementIntakeRow,
          PrefetchHooks Function({bool supplementId})
        > {
  $$SupplementIntakesTableTableManager(
    _$AppDatabase db,
    $SupplementIntakesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SupplementIntakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SupplementIntakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SupplementIntakesTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<String> supplementId = const Value.absent(),
                Value<DateTime> takenDate = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupplementIntakesCompanion(
                supplementId: supplementId,
                takenDate: takenDate,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String supplementId,
                required DateTime takenDate,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => SupplementIntakesCompanion.insert(
                supplementId: supplementId,
                takenDate: takenDate,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SupplementIntakesTable, SupplementIntakeRow>(
                    table,
                  ),
                  $$SupplementIntakesTableReferences(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: ({supplementId = false}) {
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
                    if (supplementId) {
                      state = state.withJoin(
                        currentTable: table,
                        currentColumn: table.supplementId,
                        referencedTable: $$SupplementIntakesTableReferences
                            ._supplementIdTable(db),
                        referencedColumn: $$SupplementIntakesTableReferences
                            ._supplementIdTable(db)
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

typedef $$SupplementIntakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SupplementIntakesTable,
      SupplementIntakeRow,
      $$SupplementIntakesTableFilterComposer,
      $$SupplementIntakesTableOrderingComposer,
      $$SupplementIntakesTableAnnotationComposer,
      $$SupplementIntakesTableCreateCompanionBuilder,
      $$SupplementIntakesTableUpdateCompanionBuilder,
      (SupplementIntakeRow, $$SupplementIntakesTableReferences),
      SupplementIntakeRow,
      PrefetchHooks Function({bool supplementId})
    >;
typedef $$WaterIntakesTableCreateCompanionBuilder =
    WaterIntakesCompanion Function({
      required DateTime intakeDate,
      required int drunkMl,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$WaterIntakesTableUpdateCompanionBuilder =
    WaterIntakesCompanion Function({
      Value<DateTime> intakeDate,
      Value<int> drunkMl,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$WaterIntakesTableFilterComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get intakeDate =>
      $composableBuilder(
        column: $table.intakeDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get drunkMl => $composableBuilder(
    column: $table.drunkMl,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WaterIntakesTableOrderingComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get intakeDate => $composableBuilder(
    column: $table.intakeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get drunkMl => $composableBuilder(
    column: $table.drunkMl,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WaterIntakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $WaterIntakesTable> {
  $$WaterIntakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get intakeDate =>
      $composableBuilder(
        column: $table.intakeDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get drunkMl =>
      $composableBuilder(column: $table.drunkMl, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WaterIntakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WaterIntakesTable,
          WaterIntakeRow,
          $$WaterIntakesTableFilterComposer,
          $$WaterIntakesTableOrderingComposer,
          $$WaterIntakesTableAnnotationComposer,
          $$WaterIntakesTableCreateCompanionBuilder,
          $$WaterIntakesTableUpdateCompanionBuilder,
          (
            WaterIntakeRow,
            BaseReferences<_$AppDatabase, $WaterIntakesTable, WaterIntakeRow>,
          ),
          WaterIntakeRow,
          PrefetchHooks Function()
        > {
  $$WaterIntakesTableTableManager(_$AppDatabase db, $WaterIntakesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WaterIntakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WaterIntakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WaterIntakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> intakeDate = const Value.absent(),
                Value<int> drunkMl = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterIntakesCompanion(
                intakeDate: intakeDate,
                drunkMl: drunkMl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime intakeDate,
                required int drunkMl,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WaterIntakesCompanion.insert(
                intakeDate: intakeDate,
                drunkMl: drunkMl,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WaterIntakesTable, WaterIntakeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $WaterIntakesTable,
                    WaterIntakeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WaterIntakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WaterIntakesTable,
      WaterIntakeRow,
      $$WaterIntakesTableFilterComposer,
      $$WaterIntakesTableOrderingComposer,
      $$WaterIntakesTableAnnotationComposer,
      $$WaterIntakesTableCreateCompanionBuilder,
      $$WaterIntakesTableUpdateCompanionBuilder,
      (
        WaterIntakeRow,
        BaseReferences<_$AppDatabase, $WaterIntakesTable, WaterIntakeRow>,
      ),
      WaterIntakeRow,
      PrefetchHooks Function()
    >;
typedef $$NutritionIntakesTableCreateCompanionBuilder =
    NutritionIntakesCompanion Function({
      required DateTime intakeDate,
      required int caloriesKcal,
      required int proteinGrams,
      required int carbsGrams,
      required int fatGrams,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$NutritionIntakesTableUpdateCompanionBuilder =
    NutritionIntakesCompanion Function({
      Value<DateTime> intakeDate,
      Value<int> caloriesKcal,
      Value<int> proteinGrams,
      Value<int> carbsGrams,
      Value<int> fatGrams,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$NutritionIntakesTableFilterComposer
    extends Composer<_$AppDatabase, $NutritionIntakesTable> {
  $$NutritionIntakesTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get intakeDate =>
      $composableBuilder(
        column: $table.intakeDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get fatGrams => $composableBuilder(
    column: $table.fatGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NutritionIntakesTableOrderingComposer
    extends Composer<_$AppDatabase, $NutritionIntakesTable> {
  $$NutritionIntakesTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get intakeDate => $composableBuilder(
    column: $table.intakeDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get fatGrams => $composableBuilder(
    column: $table.fatGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NutritionIntakesTableAnnotationComposer
    extends Composer<_$AppDatabase, $NutritionIntakesTable> {
  $$NutritionIntakesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get intakeDate =>
      $composableBuilder(
        column: $table.intakeDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get caloriesKcal => $composableBuilder(
    column: $table.caloriesKcal,
    builder: (column) => column,
  );

  GeneratedColumn<int> get proteinGrams => $composableBuilder(
    column: $table.proteinGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get carbsGrams => $composableBuilder(
    column: $table.carbsGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get fatGrams =>
      $composableBuilder(column: $table.fatGrams, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NutritionIntakesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NutritionIntakesTable,
          NutritionIntakeRow,
          $$NutritionIntakesTableFilterComposer,
          $$NutritionIntakesTableOrderingComposer,
          $$NutritionIntakesTableAnnotationComposer,
          $$NutritionIntakesTableCreateCompanionBuilder,
          $$NutritionIntakesTableUpdateCompanionBuilder,
          (
            NutritionIntakeRow,
            BaseReferences<
              _$AppDatabase,
              $NutritionIntakesTable,
              NutritionIntakeRow
            >,
          ),
          NutritionIntakeRow,
          PrefetchHooks Function()
        > {
  $$NutritionIntakesTableTableManager(
    _$AppDatabase db,
    $NutritionIntakesTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NutritionIntakesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NutritionIntakesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NutritionIntakesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> intakeDate = const Value.absent(),
                Value<int> caloriesKcal = const Value.absent(),
                Value<int> proteinGrams = const Value.absent(),
                Value<int> carbsGrams = const Value.absent(),
                Value<int> fatGrams = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NutritionIntakesCompanion(
                intakeDate: intakeDate,
                caloriesKcal: caloriesKcal,
                proteinGrams: proteinGrams,
                carbsGrams: carbsGrams,
                fatGrams: fatGrams,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime intakeDate,
                required int caloriesKcal,
                required int proteinGrams,
                required int carbsGrams,
                required int fatGrams,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NutritionIntakesCompanion.insert(
                intakeDate: intakeDate,
                caloriesKcal: caloriesKcal,
                proteinGrams: proteinGrams,
                carbsGrams: carbsGrams,
                fatGrams: fatGrams,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NutritionIntakesTable, NutritionIntakeRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $NutritionIntakesTable,
                    NutritionIntakeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NutritionIntakesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NutritionIntakesTable,
      NutritionIntakeRow,
      $$NutritionIntakesTableFilterComposer,
      $$NutritionIntakesTableOrderingComposer,
      $$NutritionIntakesTableAnnotationComposer,
      $$NutritionIntakesTableCreateCompanionBuilder,
      $$NutritionIntakesTableUpdateCompanionBuilder,
      (
        NutritionIntakeRow,
        BaseReferences<
          _$AppDatabase,
          $NutritionIntakesTable,
          NutritionIntakeRow
        >,
      ),
      NutritionIntakeRow,
      PrefetchHooks Function()
    >;
typedef $$KpiSettingsTableCreateCompanionBuilder =
    KpiSettingsCompanion Function({
      Value<int> id,
      Value<DateTime?> planStartDate,
      required int steadyWeightGrams,
      required int slightLossGrams,
      required int weightPeriodWeeks,
      required int weighDays,
      required int waistPeriodWeeks,
      required int waistLossMinMm,
      required int waistLossMaxMm,
      required int waistEveryDays,
      required int circumferenceGainMinMm,
      required int circumferenceGainMaxMm,
      required int circumferencePeriodWeeks,
      required int circumferenceEveryDays,
      required bool showPreviousPhotos,
      required int photosEveryDays,
      Value<DateTime> updatedAt,
    });
typedef $$KpiSettingsTableUpdateCompanionBuilder =
    KpiSettingsCompanion Function({
      Value<int> id,
      Value<DateTime?> planStartDate,
      Value<int> steadyWeightGrams,
      Value<int> slightLossGrams,
      Value<int> weightPeriodWeeks,
      Value<int> weighDays,
      Value<int> waistPeriodWeeks,
      Value<int> waistLossMinMm,
      Value<int> waistLossMaxMm,
      Value<int> waistEveryDays,
      Value<int> circumferenceGainMinMm,
      Value<int> circumferenceGainMaxMm,
      Value<int> circumferencePeriodWeeks,
      Value<int> circumferenceEveryDays,
      Value<bool> showPreviousPhotos,
      Value<int> photosEveryDays,
      Value<DateTime> updatedAt,
    });

class $$KpiSettingsTableFilterComposer
    extends Composer<_$AppDatabase, $KpiSettingsTable> {
  $$KpiSettingsTableFilterComposer({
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

  ColumnWithTypeConverterFilters<DateTime?, DateTime, String>
  get planStartDate => $composableBuilder(
    column: $table.planStartDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get steadyWeightGrams => $composableBuilder(
    column: $table.steadyWeightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get slightLossGrams => $composableBuilder(
    column: $table.slightLossGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weightPeriodWeeks => $composableBuilder(
    column: $table.weightPeriodWeeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get weighDays => $composableBuilder(
    column: $table.weighDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waistPeriodWeeks => $composableBuilder(
    column: $table.waistPeriodWeeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waistLossMinMm => $composableBuilder(
    column: $table.waistLossMinMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waistLossMaxMm => $composableBuilder(
    column: $table.waistLossMaxMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get waistEveryDays => $composableBuilder(
    column: $table.waistEveryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get circumferenceGainMinMm => $composableBuilder(
    column: $table.circumferenceGainMinMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get circumferenceGainMaxMm => $composableBuilder(
    column: $table.circumferenceGainMaxMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get circumferencePeriodWeeks => $composableBuilder(
    column: $table.circumferencePeriodWeeks,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get circumferenceEveryDays => $composableBuilder(
    column: $table.circumferenceEveryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get showPreviousPhotos => $composableBuilder(
    column: $table.showPreviousPhotos,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get photosEveryDays => $composableBuilder(
    column: $table.photosEveryDays,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$KpiSettingsTableOrderingComposer
    extends Composer<_$AppDatabase, $KpiSettingsTable> {
  $$KpiSettingsTableOrderingComposer({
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

  ColumnOrderings<String> get planStartDate => $composableBuilder(
    column: $table.planStartDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get steadyWeightGrams => $composableBuilder(
    column: $table.steadyWeightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get slightLossGrams => $composableBuilder(
    column: $table.slightLossGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightPeriodWeeks => $composableBuilder(
    column: $table.weightPeriodWeeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weighDays => $composableBuilder(
    column: $table.weighDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waistPeriodWeeks => $composableBuilder(
    column: $table.waistPeriodWeeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waistLossMinMm => $composableBuilder(
    column: $table.waistLossMinMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waistLossMaxMm => $composableBuilder(
    column: $table.waistLossMaxMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get waistEveryDays => $composableBuilder(
    column: $table.waistEveryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get circumferenceGainMinMm => $composableBuilder(
    column: $table.circumferenceGainMinMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get circumferenceGainMaxMm => $composableBuilder(
    column: $table.circumferenceGainMaxMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get circumferencePeriodWeeks => $composableBuilder(
    column: $table.circumferencePeriodWeeks,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get circumferenceEveryDays => $composableBuilder(
    column: $table.circumferenceEveryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get showPreviousPhotos => $composableBuilder(
    column: $table.showPreviousPhotos,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get photosEveryDays => $composableBuilder(
    column: $table.photosEveryDays,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$KpiSettingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $KpiSettingsTable> {
  $$KpiSettingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime?, String> get planStartDate =>
      $composableBuilder(
        column: $table.planStartDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get steadyWeightGrams => $composableBuilder(
    column: $table.steadyWeightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get slightLossGrams => $composableBuilder(
    column: $table.slightLossGrams,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weightPeriodWeeks => $composableBuilder(
    column: $table.weightPeriodWeeks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get weighDays =>
      $composableBuilder(column: $table.weighDays, builder: (column) => column);

  GeneratedColumn<int> get waistPeriodWeeks => $composableBuilder(
    column: $table.waistPeriodWeeks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waistLossMinMm => $composableBuilder(
    column: $table.waistLossMinMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waistLossMaxMm => $composableBuilder(
    column: $table.waistLossMaxMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get waistEveryDays => $composableBuilder(
    column: $table.waistEveryDays,
    builder: (column) => column,
  );

  GeneratedColumn<int> get circumferenceGainMinMm => $composableBuilder(
    column: $table.circumferenceGainMinMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get circumferenceGainMaxMm => $composableBuilder(
    column: $table.circumferenceGainMaxMm,
    builder: (column) => column,
  );

  GeneratedColumn<int> get circumferencePeriodWeeks => $composableBuilder(
    column: $table.circumferencePeriodWeeks,
    builder: (column) => column,
  );

  GeneratedColumn<int> get circumferenceEveryDays => $composableBuilder(
    column: $table.circumferenceEveryDays,
    builder: (column) => column,
  );

  GeneratedColumn<bool> get showPreviousPhotos => $composableBuilder(
    column: $table.showPreviousPhotos,
    builder: (column) => column,
  );

  GeneratedColumn<int> get photosEveryDays => $composableBuilder(
    column: $table.photosEveryDays,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$KpiSettingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $KpiSettingsTable,
          KpiSettingsRow,
          $$KpiSettingsTableFilterComposer,
          $$KpiSettingsTableOrderingComposer,
          $$KpiSettingsTableAnnotationComposer,
          $$KpiSettingsTableCreateCompanionBuilder,
          $$KpiSettingsTableUpdateCompanionBuilder,
          (
            KpiSettingsRow,
            BaseReferences<_$AppDatabase, $KpiSettingsTable, KpiSettingsRow>,
          ),
          KpiSettingsRow,
          PrefetchHooks Function()
        > {
  $$KpiSettingsTableTableManager(_$AppDatabase db, $KpiSettingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$KpiSettingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$KpiSettingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$KpiSettingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime?> planStartDate = const Value.absent(),
                Value<int> steadyWeightGrams = const Value.absent(),
                Value<int> slightLossGrams = const Value.absent(),
                Value<int> weightPeriodWeeks = const Value.absent(),
                Value<int> weighDays = const Value.absent(),
                Value<int> waistPeriodWeeks = const Value.absent(),
                Value<int> waistLossMinMm = const Value.absent(),
                Value<int> waistLossMaxMm = const Value.absent(),
                Value<int> waistEveryDays = const Value.absent(),
                Value<int> circumferenceGainMinMm = const Value.absent(),
                Value<int> circumferenceGainMaxMm = const Value.absent(),
                Value<int> circumferencePeriodWeeks = const Value.absent(),
                Value<int> circumferenceEveryDays = const Value.absent(),
                Value<bool> showPreviousPhotos = const Value.absent(),
                Value<int> photosEveryDays = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
              }) => KpiSettingsCompanion(
                id: id,
                planStartDate: planStartDate,
                steadyWeightGrams: steadyWeightGrams,
                slightLossGrams: slightLossGrams,
                weightPeriodWeeks: weightPeriodWeeks,
                weighDays: weighDays,
                waistPeriodWeeks: waistPeriodWeeks,
                waistLossMinMm: waistLossMinMm,
                waistLossMaxMm: waistLossMaxMm,
                waistEveryDays: waistEveryDays,
                circumferenceGainMinMm: circumferenceGainMinMm,
                circumferenceGainMaxMm: circumferenceGainMaxMm,
                circumferencePeriodWeeks: circumferencePeriodWeeks,
                circumferenceEveryDays: circumferenceEveryDays,
                showPreviousPhotos: showPreviousPhotos,
                photosEveryDays: photosEveryDays,
                updatedAt: updatedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<DateTime?> planStartDate = const Value.absent(),
                required int steadyWeightGrams,
                required int slightLossGrams,
                required int weightPeriodWeeks,
                required int weighDays,
                required int waistPeriodWeeks,
                required int waistLossMinMm,
                required int waistLossMaxMm,
                required int waistEveryDays,
                required int circumferenceGainMinMm,
                required int circumferenceGainMaxMm,
                required int circumferencePeriodWeeks,
                required int circumferenceEveryDays,
                required bool showPreviousPhotos,
                required int photosEveryDays,
                Value<DateTime> updatedAt = const Value.absent(),
              }) => KpiSettingsCompanion.insert(
                id: id,
                planStartDate: planStartDate,
                steadyWeightGrams: steadyWeightGrams,
                slightLossGrams: slightLossGrams,
                weightPeriodWeeks: weightPeriodWeeks,
                weighDays: weighDays,
                waistPeriodWeeks: waistPeriodWeeks,
                waistLossMinMm: waistLossMinMm,
                waistLossMaxMm: waistLossMaxMm,
                waistEveryDays: waistEveryDays,
                circumferenceGainMinMm: circumferenceGainMinMm,
                circumferenceGainMaxMm: circumferenceGainMaxMm,
                circumferencePeriodWeeks: circumferencePeriodWeeks,
                circumferenceEveryDays: circumferenceEveryDays,
                showPreviousPhotos: showPreviousPhotos,
                photosEveryDays: photosEveryDays,
                updatedAt: updatedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$KpiSettingsTable, KpiSettingsRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $KpiSettingsTable,
                    KpiSettingsRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$KpiSettingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $KpiSettingsTable,
      KpiSettingsRow,
      $$KpiSettingsTableFilterComposer,
      $$KpiSettingsTableOrderingComposer,
      $$KpiSettingsTableAnnotationComposer,
      $$KpiSettingsTableCreateCompanionBuilder,
      $$KpiSettingsTableUpdateCompanionBuilder,
      (
        KpiSettingsRow,
        BaseReferences<_$AppDatabase, $KpiSettingsTable, KpiSettingsRow>,
      ),
      KpiSettingsRow,
      PrefetchHooks Function()
    >;
typedef $$WeightMeasurementsTableCreateCompanionBuilder =
    WeightMeasurementsCompanion Function({
      required DateTime measurementDate,
      required int weightGrams,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$WeightMeasurementsTableUpdateCompanionBuilder =
    WeightMeasurementsCompanion Function({
      Value<DateTime> measurementDate,
      Value<int> weightGrams,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$WeightMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $WeightMeasurementsTable> {
  $$WeightMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get measurementDate => $composableBuilder(
    column: $table.measurementDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$WeightMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $WeightMeasurementsTable> {
  $$WeightMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get measurementDate => $composableBuilder(
    column: $table.measurementDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$WeightMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $WeightMeasurementsTable> {
  $$WeightMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get measurementDate =>
      $composableBuilder(
        column: $table.measurementDate,
        builder: (column) => column,
      );

  GeneratedColumn<int> get weightGrams => $composableBuilder(
    column: $table.weightGrams,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$WeightMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $WeightMeasurementsTable,
          WeightMeasurementRow,
          $$WeightMeasurementsTableFilterComposer,
          $$WeightMeasurementsTableOrderingComposer,
          $$WeightMeasurementsTableAnnotationComposer,
          $$WeightMeasurementsTableCreateCompanionBuilder,
          $$WeightMeasurementsTableUpdateCompanionBuilder,
          (
            WeightMeasurementRow,
            BaseReferences<
              _$AppDatabase,
              $WeightMeasurementsTable,
              WeightMeasurementRow
            >,
          ),
          WeightMeasurementRow,
          PrefetchHooks Function()
        > {
  $$WeightMeasurementsTableTableManager(
    _$AppDatabase db,
    $WeightMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$WeightMeasurementsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$WeightMeasurementsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$WeightMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> measurementDate = const Value.absent(),
                Value<int> weightGrams = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeightMeasurementsCompanion(
                measurementDate: measurementDate,
                weightGrams: weightGrams,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime measurementDate,
                required int weightGrams,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => WeightMeasurementsCompanion.insert(
                measurementDate: measurementDate,
                weightGrams: weightGrams,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$WeightMeasurementsTable, WeightMeasurementRow>(
                    table,
                  ),
                  BaseReferences<
                    _$AppDatabase,
                    $WeightMeasurementsTable,
                    WeightMeasurementRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$WeightMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $WeightMeasurementsTable,
      WeightMeasurementRow,
      $$WeightMeasurementsTableFilterComposer,
      $$WeightMeasurementsTableOrderingComposer,
      $$WeightMeasurementsTableAnnotationComposer,
      $$WeightMeasurementsTableCreateCompanionBuilder,
      $$WeightMeasurementsTableUpdateCompanionBuilder,
      (
        WeightMeasurementRow,
        BaseReferences<
          _$AppDatabase,
          $WeightMeasurementsTable,
          WeightMeasurementRow
        >,
      ),
      WeightMeasurementRow,
      PrefetchHooks Function()
    >;
typedef $$CircumferenceMeasurementsTableCreateCompanionBuilder =
    CircumferenceMeasurementsCompanion Function({
      required DateTime measurementDate,
      required String bodyPart,
      required int lengthMm,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$CircumferenceMeasurementsTableUpdateCompanionBuilder =
    CircumferenceMeasurementsCompanion Function({
      Value<DateTime> measurementDate,
      Value<String> bodyPart,
      Value<int> lengthMm,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$CircumferenceMeasurementsTableFilterComposer
    extends Composer<_$AppDatabase, $CircumferenceMeasurementsTable> {
  $$CircumferenceMeasurementsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnWithTypeConverterFilters<DateTime, DateTime, String>
  get measurementDate => $composableBuilder(
    column: $table.measurementDate,
    builder: (column) => ColumnWithTypeConverterFilters(column),
  );

  ColumnFilters<String> get bodyPart => $composableBuilder(
    column: $table.bodyPart,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get lengthMm => $composableBuilder(
    column: $table.lengthMm,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$CircumferenceMeasurementsTableOrderingComposer
    extends Composer<_$AppDatabase, $CircumferenceMeasurementsTable> {
  $$CircumferenceMeasurementsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get measurementDate => $composableBuilder(
    column: $table.measurementDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get bodyPart => $composableBuilder(
    column: $table.bodyPart,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get lengthMm => $composableBuilder(
    column: $table.lengthMm,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$CircumferenceMeasurementsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CircumferenceMeasurementsTable> {
  $$CircumferenceMeasurementsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumnWithTypeConverter<DateTime, String> get measurementDate =>
      $composableBuilder(
        column: $table.measurementDate,
        builder: (column) => column,
      );

  GeneratedColumn<String> get bodyPart =>
      $composableBuilder(column: $table.bodyPart, builder: (column) => column);

  GeneratedColumn<int> get lengthMm =>
      $composableBuilder(column: $table.lengthMm, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$CircumferenceMeasurementsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $CircumferenceMeasurementsTable,
          CircumferenceMeasurementRow,
          $$CircumferenceMeasurementsTableFilterComposer,
          $$CircumferenceMeasurementsTableOrderingComposer,
          $$CircumferenceMeasurementsTableAnnotationComposer,
          $$CircumferenceMeasurementsTableCreateCompanionBuilder,
          $$CircumferenceMeasurementsTableUpdateCompanionBuilder,
          (
            CircumferenceMeasurementRow,
            BaseReferences<
              _$AppDatabase,
              $CircumferenceMeasurementsTable,
              CircumferenceMeasurementRow
            >,
          ),
          CircumferenceMeasurementRow,
          PrefetchHooks Function()
        > {
  $$CircumferenceMeasurementsTableTableManager(
    _$AppDatabase db,
    $CircumferenceMeasurementsTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CircumferenceMeasurementsTableFilterComposer(
                $db: db,
                $table: table,
              ),
          createOrderingComposer: () =>
              $$CircumferenceMeasurementsTableOrderingComposer(
                $db: db,
                $table: table,
              ),
          createComputedFieldComposer: () =>
              $$CircumferenceMeasurementsTableAnnotationComposer(
                $db: db,
                $table: table,
              ),
          updateCompanionCallback:
              ({
                Value<DateTime> measurementDate = const Value.absent(),
                Value<String> bodyPart = const Value.absent(),
                Value<int> lengthMm = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CircumferenceMeasurementsCompanion(
                measurementDate: measurementDate,
                bodyPart: bodyPart,
                lengthMm: lengthMm,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime measurementDate,
                required String bodyPart,
                required int lengthMm,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => CircumferenceMeasurementsCompanion.insert(
                measurementDate: measurementDate,
                bodyPart: bodyPart,
                lengthMm: lengthMm,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<
                    $CircumferenceMeasurementsTable,
                    CircumferenceMeasurementRow
                  >(table),
                  BaseReferences<
                    _$AppDatabase,
                    $CircumferenceMeasurementsTable,
                    CircumferenceMeasurementRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$CircumferenceMeasurementsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $CircumferenceMeasurementsTable,
      CircumferenceMeasurementRow,
      $$CircumferenceMeasurementsTableFilterComposer,
      $$CircumferenceMeasurementsTableOrderingComposer,
      $$CircumferenceMeasurementsTableAnnotationComposer,
      $$CircumferenceMeasurementsTableCreateCompanionBuilder,
      $$CircumferenceMeasurementsTableUpdateCompanionBuilder,
      (
        CircumferenceMeasurementRow,
        BaseReferences<
          _$AppDatabase,
          $CircumferenceMeasurementsTable,
          CircumferenceMeasurementRow
        >,
      ),
      CircumferenceMeasurementRow,
      PrefetchHooks Function()
    >;
typedef $$ProgressPhotosTableCreateCompanionBuilder =
    ProgressPhotosCompanion Function({
      required String id,
      required DateTime photoDate,
      required int position,
      required Uint8List image,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });
typedef $$ProgressPhotosTableUpdateCompanionBuilder =
    ProgressPhotosCompanion Function({
      Value<String> id,
      Value<DateTime> photoDate,
      Value<int> position,
      Value<Uint8List> image,
      Value<DateTime> updatedAt,
      Value<int> rowid,
    });

class $$ProgressPhotosTableFilterComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableFilterComposer({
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

  ColumnWithTypeConverterFilters<DateTime, DateTime, String> get photoDate =>
      $composableBuilder(
        column: $table.photoDate,
        builder: (column) => ColumnWithTypeConverterFilters(column),
      );

  ColumnFilters<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$ProgressPhotosTableOrderingComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableOrderingComposer({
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

  ColumnOrderings<String> get photoDate => $composableBuilder(
    column: $table.photoDate,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get position => $composableBuilder(
    column: $table.position,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<Uint8List> get image => $composableBuilder(
    column: $table.image,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$ProgressPhotosTableAnnotationComposer
    extends Composer<_$AppDatabase, $ProgressPhotosTable> {
  $$ProgressPhotosTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumnWithTypeConverter<DateTime, String> get photoDate =>
      $composableBuilder(column: $table.photoDate, builder: (column) => column);

  GeneratedColumn<int> get position =>
      $composableBuilder(column: $table.position, builder: (column) => column);

  GeneratedColumn<Uint8List> get image =>
      $composableBuilder(column: $table.image, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$ProgressPhotosTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $ProgressPhotosTable,
          ProgressPhotoRow,
          $$ProgressPhotosTableFilterComposer,
          $$ProgressPhotosTableOrderingComposer,
          $$ProgressPhotosTableAnnotationComposer,
          $$ProgressPhotosTableCreateCompanionBuilder,
          $$ProgressPhotosTableUpdateCompanionBuilder,
          (
            ProgressPhotoRow,
            BaseReferences<
              _$AppDatabase,
              $ProgressPhotosTable,
              ProgressPhotoRow
            >,
          ),
          ProgressPhotoRow,
          PrefetchHooks Function()
        > {
  $$ProgressPhotosTableTableManager(
    _$AppDatabase db,
    $ProgressPhotosTable table,
  ) : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$ProgressPhotosTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$ProgressPhotosTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$ProgressPhotosTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> photoDate = const Value.absent(),
                Value<int> position = const Value.absent(),
                Value<Uint8List> image = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion(
                id: id,
                photoDate: photoDate,
                position: position,
                image: image,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime photoDate,
                required int position,
                required Uint8List image,
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => ProgressPhotosCompanion.insert(
                id: id,
                photoDate: photoDate,
                position: position,
                image: image,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$ProgressPhotosTable, ProgressPhotoRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $ProgressPhotosTable,
                    ProgressPhotoRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$ProgressPhotosTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $ProgressPhotosTable,
      ProgressPhotoRow,
      $$ProgressPhotosTableFilterComposer,
      $$ProgressPhotosTableOrderingComposer,
      $$ProgressPhotosTableAnnotationComposer,
      $$ProgressPhotosTableCreateCompanionBuilder,
      $$ProgressPhotosTableUpdateCompanionBuilder,
      (
        ProgressPhotoRow,
        BaseReferences<_$AppDatabase, $ProgressPhotosTable, ProgressPhotoRow>,
      ),
      ProgressPhotoRow,
      PrefetchHooks Function()
    >;
typedef $$NightsTableCreateCompanionBuilder = NightsCompanion Function({
  required String id,
  required DateTime markedAt,
  Value<DateTime?> typedAsleepAt,
  Value<DateTime?> wokeAt,
  Value<String?> rating,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$NightsTableUpdateCompanionBuilder = NightsCompanion Function({
  Value<String> id,
  Value<DateTime> markedAt,
  Value<DateTime?> typedAsleepAt,
  Value<DateTime?> wokeAt,
  Value<String?> rating,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$NightsTableFilterComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableFilterComposer({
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

  ColumnFilters<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get typedAsleepAt => $composableBuilder(
    column: $table.typedAsleepAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get wokeAt => $composableBuilder(
    column: $table.wokeAt,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$NightsTableOrderingComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableOrderingComposer({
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

  ColumnOrderings<DateTime> get markedAt => $composableBuilder(
    column: $table.markedAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get typedAsleepAt => $composableBuilder(
    column: $table.typedAsleepAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get wokeAt => $composableBuilder(
    column: $table.wokeAt,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rating => $composableBuilder(
    column: $table.rating,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$NightsTableAnnotationComposer
    extends Composer<_$AppDatabase, $NightsTable> {
  $$NightsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get markedAt =>
      $composableBuilder(column: $table.markedAt, builder: (column) => column);

  GeneratedColumn<DateTime> get typedAsleepAt => $composableBuilder(
    column: $table.typedAsleepAt,
    builder: (column) => column,
  );

  GeneratedColumn<DateTime> get wokeAt =>
      $composableBuilder(column: $table.wokeAt, builder: (column) => column);

  GeneratedColumn<String> get rating =>
      $composableBuilder(column: $table.rating, builder: (column) => column);

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$NightsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $NightsTable,
          NightRow,
          $$NightsTableFilterComposer,
          $$NightsTableOrderingComposer,
          $$NightsTableAnnotationComposer,
          $$NightsTableCreateCompanionBuilder,
          $$NightsTableUpdateCompanionBuilder,
          (NightRow, BaseReferences<_$AppDatabase, $NightsTable, NightRow>),
          NightRow,
          PrefetchHooks Function()
        > {
  $$NightsTableTableManager(_$AppDatabase db, $NightsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$NightsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$NightsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$NightsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<String> id = const Value.absent(),
                Value<DateTime> markedAt = const Value.absent(),
                Value<DateTime?> typedAsleepAt = const Value.absent(),
                Value<DateTime?> wokeAt = const Value.absent(),
                Value<String?> rating = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightsCompanion(
                id: id,
                markedAt: markedAt,
                typedAsleepAt: typedAsleepAt,
                wokeAt: wokeAt,
                rating: rating,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required String id,
                required DateTime markedAt,
                Value<DateTime?> typedAsleepAt = const Value.absent(),
                Value<DateTime?> wokeAt = const Value.absent(),
                Value<String?> rating = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => NightsCompanion.insert(
                id: id,
                markedAt: markedAt,
                typedAsleepAt: typedAsleepAt,
                wokeAt: wokeAt,
                rating: rating,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$NightsTable, NightRow>(table),
                  BaseReferences<_$AppDatabase, $NightsTable, NightRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$NightsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $NightsTable,
      NightRow,
      $$NightsTableFilterComposer,
      $$NightsTableOrderingComposer,
      $$NightsTableAnnotationComposer,
      $$NightsTableCreateCompanionBuilder,
      $$NightsTableUpdateCompanionBuilder,
      (NightRow, BaseReferences<_$AppDatabase, $NightsTable, NightRow>),
      NightRow,
      PrefetchHooks Function()
    >;
typedef $$SyncStatesTableCreateCompanionBuilder = SyncStatesCompanion Function({
  Value<int> id,
  required String accountId,
  Value<bool> applyingRemote,
  Value<int> pulledSeq,
  Value<DateTime?> syncedAt,
});
typedef $$SyncStatesTableUpdateCompanionBuilder = SyncStatesCompanion Function({
  Value<int> id,
  Value<String> accountId,
  Value<bool> applyingRemote,
  Value<int> pulledSeq,
  Value<DateTime?> syncedAt,
});

class $$SyncStatesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableFilterComposer({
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

  ColumnFilters<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<bool> get applyingRemote => $composableBuilder(
    column: $table.applyingRemote,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<int> get pulledSeq => $composableBuilder(
    column: $table.pulledSeq,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncStatesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableOrderingComposer({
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

  ColumnOrderings<String> get accountId => $composableBuilder(
    column: $table.accountId,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<bool> get applyingRemote => $composableBuilder(
    column: $table.applyingRemote,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<int> get pulledSeq => $composableBuilder(
    column: $table.pulledSeq,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get syncedAt => $composableBuilder(
    column: $table.syncedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncStatesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncStatesTable> {
  $$SyncStatesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get accountId =>
      $composableBuilder(column: $table.accountId, builder: (column) => column);

  GeneratedColumn<bool> get applyingRemote => $composableBuilder(
    column: $table.applyingRemote,
    builder: (column) => column,
  );

  GeneratedColumn<int> get pulledSeq =>
      $composableBuilder(column: $table.pulledSeq, builder: (column) => column);

  GeneratedColumn<DateTime> get syncedAt =>
      $composableBuilder(column: $table.syncedAt, builder: (column) => column);
}

class $$SyncStatesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncStatesTable,
          SyncStateRow,
          $$SyncStatesTableFilterComposer,
          $$SyncStatesTableOrderingComposer,
          $$SyncStatesTableAnnotationComposer,
          $$SyncStatesTableCreateCompanionBuilder,
          $$SyncStatesTableUpdateCompanionBuilder,
          (
            SyncStateRow,
            BaseReferences<_$AppDatabase, $SyncStatesTable, SyncStateRow>,
          ),
          SyncStateRow,
          PrefetchHooks Function()
        > {
  $$SyncStatesTableTableManager(_$AppDatabase db, $SyncStatesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncStatesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncStatesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncStatesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> accountId = const Value.absent(),
                Value<bool> applyingRemote = const Value.absent(),
                Value<int> pulledSeq = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
              }) => SyncStatesCompanion(
                id: id,
                accountId: accountId,
                applyingRemote: applyingRemote,
                pulledSeq: pulledSeq,
                syncedAt: syncedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String accountId,
                Value<bool> applyingRemote = const Value.absent(),
                Value<int> pulledSeq = const Value.absent(),
                Value<DateTime?> syncedAt = const Value.absent(),
              }) => SyncStatesCompanion.insert(
                id: id,
                accountId: accountId,
                applyingRemote: applyingRemote,
                pulledSeq: pulledSeq,
                syncedAt: syncedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncStatesTable, SyncStateRow>(table),
                  BaseReferences<_$AppDatabase, $SyncStatesTable, SyncStateRow>(
                    db,
                    table,
                    e,
                  ),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncStatesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncStatesTable,
      SyncStateRow,
      $$SyncStatesTableFilterComposer,
      $$SyncStatesTableOrderingComposer,
      $$SyncStatesTableAnnotationComposer,
      $$SyncStatesTableCreateCompanionBuilder,
      $$SyncStatesTableUpdateCompanionBuilder,
      (
        SyncStateRow,
        BaseReferences<_$AppDatabase, $SyncStatesTable, SyncStateRow>,
      ),
      SyncStateRow,
      PrefetchHooks Function()
    >;
typedef $$SyncChangesTableCreateCompanionBuilder =
    SyncChangesCompanion Function({
      Value<int> id,
      required String changedTable,
      required String rowKey,
      required DateTime changedAt,
    });
typedef $$SyncChangesTableUpdateCompanionBuilder =
    SyncChangesCompanion Function({
      Value<int> id,
      Value<String> changedTable,
      Value<String> rowKey,
      Value<DateTime> changedAt,
    });

class $$SyncChangesTableFilterComposer
    extends Composer<_$AppDatabase, $SyncChangesTable> {
  $$SyncChangesTableFilterComposer({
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

  ColumnFilters<String> get changedTable => $composableBuilder(
    column: $table.changedTable,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<String> get rowKey => $composableBuilder(
    column: $table.rowKey,
    builder: (column) => ColumnFilters(column),
  );

  ColumnFilters<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$SyncChangesTableOrderingComposer
    extends Composer<_$AppDatabase, $SyncChangesTable> {
  $$SyncChangesTableOrderingComposer({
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

  ColumnOrderings<String> get changedTable => $composableBuilder(
    column: $table.changedTable,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<String> get rowKey => $composableBuilder(
    column: $table.rowKey,
    builder: (column) => ColumnOrderings(column),
  );

  ColumnOrderings<DateTime> get changedAt => $composableBuilder(
    column: $table.changedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$SyncChangesTableAnnotationComposer
    extends Composer<_$AppDatabase, $SyncChangesTable> {
  $$SyncChangesTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<int> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get changedTable => $composableBuilder(
    column: $table.changedTable,
    builder: (column) => column,
  );

  GeneratedColumn<String> get rowKey =>
      $composableBuilder(column: $table.rowKey, builder: (column) => column);

  GeneratedColumn<DateTime> get changedAt =>
      $composableBuilder(column: $table.changedAt, builder: (column) => column);
}

class $$SyncChangesTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $SyncChangesTable,
          SyncChangeRow,
          $$SyncChangesTableFilterComposer,
          $$SyncChangesTableOrderingComposer,
          $$SyncChangesTableAnnotationComposer,
          $$SyncChangesTableCreateCompanionBuilder,
          $$SyncChangesTableUpdateCompanionBuilder,
          (
            SyncChangeRow,
            BaseReferences<_$AppDatabase, $SyncChangesTable, SyncChangeRow>,
          ),
          SyncChangeRow,
          PrefetchHooks Function()
        > {
  $$SyncChangesTableTableManager(_$AppDatabase db, $SyncChangesTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$SyncChangesTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$SyncChangesTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$SyncChangesTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                Value<String> changedTable = const Value.absent(),
                Value<String> rowKey = const Value.absent(),
                Value<DateTime> changedAt = const Value.absent(),
              }) => SyncChangesCompanion(
                id: id,
                changedTable: changedTable,
                rowKey: rowKey,
                changedAt: changedAt,
              ),
          createCompanionCallback:
              ({
                Value<int> id = const Value.absent(),
                required String changedTable,
                required String rowKey,
                required DateTime changedAt,
              }) => SyncChangesCompanion.insert(
                id: id,
                changedTable: changedTable,
                rowKey: rowKey,
                changedAt: changedAt,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$SyncChangesTable, SyncChangeRow>(table),
                  BaseReferences<
                    _$AppDatabase,
                    $SyncChangesTable,
                    SyncChangeRow
                  >(db, table, e),
                ),
              )
              .toList(),
          prefetchHooksCallback: null,
        ),
      );
}

typedef $$SyncChangesTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $SyncChangesTable,
      SyncChangeRow,
      $$SyncChangesTableFilterComposer,
      $$SyncChangesTableOrderingComposer,
      $$SyncChangesTableAnnotationComposer,
      $$SyncChangesTableCreateCompanionBuilder,
      $$SyncChangesTableUpdateCompanionBuilder,
      (
        SyncChangeRow,
        BaseReferences<_$AppDatabase, $SyncChangesTable, SyncChangeRow>,
      ),
      SyncChangeRow,
      PrefetchHooks Function()
    >;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$UserProfilesTableTableManager get userProfiles =>
      $$UserProfilesTableTableManager(_db, _db.userProfiles);
  $$SleepSettingsTableTableManager get sleepSettings =>
      $$SleepSettingsTableTableManager(_db, _db.sleepSettings);
  $$WeeklyTrainingSchedulesTableTableManager get weeklyTrainingSchedules =>
      $$WeeklyTrainingSchedulesTableTableManager(
        _db,
        _db.weeklyTrainingSchedules,
      );
  $$ScheduledTrainingDaysTableTableManager get scheduledTrainingDays =>
      $$ScheduledTrainingDaysTableTableManager(_db, _db.scheduledTrainingDays);
  $$TrainingLogsTableTableManager get trainingLogs =>
      $$TrainingLogsTableTableManager(_db, _db.trainingLogs);
  $$TrainingPlansTableTableManager get trainingPlans =>
      $$TrainingPlansTableTableManager(_db, _db.trainingPlans);
  $$PlanExercisesTableTableManager get planExercises =>
      $$PlanExercisesTableTableManager(_db, _db.planExercises);
  $$TrainingSetsLogTableTableManager get trainingSetsLog =>
      $$TrainingSetsLogTableTableManager(_db, _db.trainingSetsLog);
  $$ExercisePhotosTableTableManager get exercisePhotos =>
      $$ExercisePhotosTableTableManager(_db, _db.exercisePhotos);
  $$FoodSettingsTableTableManager get foodSettings =>
      $$FoodSettingsTableTableManager(_db, _db.foodSettings);
  $$SupplementsTableTableManager get supplements =>
      $$SupplementsTableTableManager(_db, _db.supplements);
  $$SupplementIntakesTableTableManager get supplementIntakes =>
      $$SupplementIntakesTableTableManager(_db, _db.supplementIntakes);
  $$WaterIntakesTableTableManager get waterIntakes =>
      $$WaterIntakesTableTableManager(_db, _db.waterIntakes);
  $$NutritionIntakesTableTableManager get nutritionIntakes =>
      $$NutritionIntakesTableTableManager(_db, _db.nutritionIntakes);
  $$KpiSettingsTableTableManager get kpiSettings =>
      $$KpiSettingsTableTableManager(_db, _db.kpiSettings);
  $$WeightMeasurementsTableTableManager get weightMeasurements =>
      $$WeightMeasurementsTableTableManager(_db, _db.weightMeasurements);
  $$CircumferenceMeasurementsTableTableManager get circumferenceMeasurements =>
      $$CircumferenceMeasurementsTableTableManager(
        _db,
        _db.circumferenceMeasurements,
      );
  $$ProgressPhotosTableTableManager get progressPhotos =>
      $$ProgressPhotosTableTableManager(_db, _db.progressPhotos);
  $$NightsTableTableManager get nights =>
      $$NightsTableTableManager(_db, _db.nights);
  $$SyncStatesTableTableManager get syncStates =>
      $$SyncStatesTableTableManager(_db, _db.syncStates);
  $$SyncChangesTableTableManager get syncChanges =>
      $$SyncChangesTableTableManager(_db, _db.syncChanges);
}
