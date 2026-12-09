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

class $TrainingsTable extends Trainings
    with TableInfo<$TrainingsTable, TrainingRow> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $TrainingsTable(this.attachedDatabase, [this._alias]);
  @override
  late final GeneratedColumnWithTypeConverter<DateTime, String> trainingDate =
      GeneratedColumn<String>(
        'training_date',
        aliasedName,
        false,
        type: DriftSqlType.string,
        requiredDuringInsert: true,
      ).withConverter<DateTime>($TrainingsTable.$convertertrainingDate);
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
    trainingDate,
    status,
    startedAt,
    finishedAt,
    updatedAt,
  ];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'trainings';
  @override
  VerificationContext validateIntegrity(
    Insertable<TrainingRow> instance, {
    bool isInserting = false,
  }) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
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
    if (data.containsKey('updated_at')) {
      context.handle(
        _updatedAtMeta,
        updatedAt.isAcceptableOrUnknown(data['updated_at']!, _updatedAtMeta),
      );
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {trainingDate};
  @override
  TrainingRow map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return TrainingRow(
      trainingDate: $TrainingsTable.$convertertrainingDate.fromSql(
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
      updatedAt: attachedDatabase.typeMapping.read(
        DriftSqlType.dateTime,
        data['${effectivePrefix}updated_at'],
      )!,
    );
  }

  @override
  $TrainingsTable createAlias(String alias) {
    return $TrainingsTable(attachedDatabase, alias);
  }

  static TypeConverter<DateTime, String> $convertertrainingDate =
      const CalendarDateConverter();
}

class TrainingRow extends DataClass implements Insertable<TrainingRow> {
  /// The day of the training.
  final DateTime trainingDate;

  /// The name of what it is set to: `active` while it is going on, `done`
  /// or `missed`.
  final String status;

  /// When it was started; null for one set done or missed without a start.
  final DateTime? startedAt;

  /// When it was ended or set done.
  final DateTime? finishedAt;
  final DateTime updatedAt;
  const TrainingRow({
    required this.trainingDate,
    required this.status,
    this.startedAt,
    this.finishedAt,
    required this.updatedAt,
  });
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    {
      map['training_date'] = Variable<String>(
        $TrainingsTable.$convertertrainingDate.toSql(trainingDate),
      );
    }
    map['status'] = Variable<String>(status);
    if (!nullToAbsent || startedAt != null) {
      map['started_at'] = Variable<DateTime>(startedAt);
    }
    if (!nullToAbsent || finishedAt != null) {
      map['finished_at'] = Variable<DateTime>(finishedAt);
    }
    map['updated_at'] = Variable<DateTime>(updatedAt);
    return map;
  }

  TrainingsCompanion toCompanion(bool nullToAbsent) {
    return TrainingsCompanion(
      trainingDate: Value(trainingDate),
      status: Value(status),
      startedAt: startedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(startedAt),
      finishedAt: finishedAt == null && nullToAbsent
          ? const Value.absent()
          : Value(finishedAt),
      updatedAt: Value(updatedAt),
    );
  }

  factory TrainingRow.fromJson(
    Map<String, dynamic> json, {
    ValueSerializer? serializer,
  }) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return TrainingRow(
      trainingDate: serializer.fromJson<DateTime>(json['trainingDate']),
      status: serializer.fromJson<String>(json['status']),
      startedAt: serializer.fromJson<DateTime?>(json['startedAt']),
      finishedAt: serializer.fromJson<DateTime?>(json['finishedAt']),
      updatedAt: serializer.fromJson<DateTime>(json['updatedAt']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'trainingDate': serializer.toJson<DateTime>(trainingDate),
      'status': serializer.toJson<String>(status),
      'startedAt': serializer.toJson<DateTime?>(startedAt),
      'finishedAt': serializer.toJson<DateTime?>(finishedAt),
      'updatedAt': serializer.toJson<DateTime>(updatedAt),
    };
  }

  TrainingRow copyWith({
    DateTime? trainingDate,
    String? status,
    Value<DateTime?> startedAt = const Value.absent(),
    Value<DateTime?> finishedAt = const Value.absent(),
    DateTime? updatedAt,
  }) => TrainingRow(
    trainingDate: trainingDate ?? this.trainingDate,
    status: status ?? this.status,
    startedAt: startedAt.present ? startedAt.value : this.startedAt,
    finishedAt: finishedAt.present ? finishedAt.value : this.finishedAt,
    updatedAt: updatedAt ?? this.updatedAt,
  );
  TrainingRow copyWithCompanion(TrainingsCompanion data) {
    return TrainingRow(
      trainingDate: data.trainingDate.present
          ? data.trainingDate.value
          : this.trainingDate,
      status: data.status.present ? data.status.value : this.status,
      startedAt: data.startedAt.present ? data.startedAt.value : this.startedAt,
      finishedAt: data.finishedAt.present
          ? data.finishedAt.value
          : this.finishedAt,
      updatedAt: data.updatedAt.present ? data.updatedAt.value : this.updatedAt,
    );
  }

  @override
  String toString() {
    return (StringBuffer('TrainingRow(')
          ..write('trainingDate: $trainingDate, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
          ..write('updatedAt: $updatedAt')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode =>
      Object.hash(trainingDate, status, startedAt, finishedAt, updatedAt);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is TrainingRow &&
          other.trainingDate == this.trainingDate &&
          other.status == this.status &&
          other.startedAt == this.startedAt &&
          other.finishedAt == this.finishedAt &&
          other.updatedAt == this.updatedAt);
}

class TrainingsCompanion extends UpdateCompanion<TrainingRow> {
  final Value<DateTime> trainingDate;
  final Value<String> status;
  final Value<DateTime?> startedAt;
  final Value<DateTime?> finishedAt;
  final Value<DateTime> updatedAt;
  final Value<int> rowid;
  const TrainingsCompanion({
    this.trainingDate = const Value.absent(),
    this.status = const Value.absent(),
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  TrainingsCompanion.insert({
    required DateTime trainingDate,
    required String status,
    this.startedAt = const Value.absent(),
    this.finishedAt = const Value.absent(),
    this.updatedAt = const Value.absent(),
    this.rowid = const Value.absent(),
  }) : trainingDate = Value(trainingDate),
       status = Value(status);
  static Insertable<TrainingRow> custom({
    Expression<String>? trainingDate,
    Expression<String>? status,
    Expression<DateTime>? startedAt,
    Expression<DateTime>? finishedAt,
    Expression<DateTime>? updatedAt,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (trainingDate != null) 'training_date': trainingDate,
      if (status != null) 'status': status,
      if (startedAt != null) 'started_at': startedAt,
      if (finishedAt != null) 'finished_at': finishedAt,
      if (updatedAt != null) 'updated_at': updatedAt,
      if (rowid != null) 'rowid': rowid,
    });
  }

  TrainingsCompanion copyWith({
    Value<DateTime>? trainingDate,
    Value<String>? status,
    Value<DateTime?>? startedAt,
    Value<DateTime?>? finishedAt,
    Value<DateTime>? updatedAt,
    Value<int>? rowid,
  }) {
    return TrainingsCompanion(
      trainingDate: trainingDate ?? this.trainingDate,
      status: status ?? this.status,
      startedAt: startedAt ?? this.startedAt,
      finishedAt: finishedAt ?? this.finishedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (trainingDate.present) {
      map['training_date'] = Variable<String>(
        $TrainingsTable.$convertertrainingDate.toSql(trainingDate.value),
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
    return (StringBuffer('TrainingsCompanion(')
          ..write('trainingDate: $trainingDate, ')
          ..write('status: $status, ')
          ..write('startedAt: $startedAt, ')
          ..write('finishedAt: $finishedAt, ')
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

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $UserProfilesTable userProfiles = $UserProfilesTable(this);
  late final $SleepSettingsTable sleepSettings = $SleepSettingsTable(this);
  late final $TrainingWeeksTable trainingWeeks = $TrainingWeeksTable(this);
  late final $TrainingDaysTable trainingDays = $TrainingDaysTable(this);
  late final $TrainingsTable trainings = $TrainingsTable(this);
  late final $TrainingPlansTable trainingPlans = $TrainingPlansTable(this);
  late final $PlanExercisesTable planExercises = $PlanExercisesTable(this);
  late final $ExercisePhotosTable exercisePhotos = $ExercisePhotosTable(this);
  late final $FoodSettingsTable foodSettings = $FoodSettingsTable(this);
  late final $SupplementsTable supplements = $SupplementsTable(this);
  late final $SupplementIntakesTable supplementIntakes =
      $SupplementIntakesTable(this);
  late final $WaterIntakesTable waterIntakes = $WaterIntakesTable(this);
  late final $NutritionIntakesTable nutritionIntakes = $NutritionIntakesTable(
    this,
  );
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities => [
    userProfiles,
    sleepSettings,
    trainingWeeks,
    trainingDays,
    trainings,
    trainingPlans,
    planExercises,
    exercisePhotos,
    foodSettings,
    supplements,
    supplementIntakes,
    waterIntakes,
    nutritionIntakes,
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
    WritePropagation(
      on: TableUpdateQuery.onTableName(
        'training_plans',
        limitUpdateKind: UpdateKind.delete,
      ),
      result: [TableUpdate('plan_exercises', kind: UpdateKind.delete)],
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
typedef $$TrainingsTableCreateCompanionBuilder = TrainingsCompanion Function({
  required DateTime trainingDate,
  required String status,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});
typedef $$TrainingsTableUpdateCompanionBuilder = TrainingsCompanion Function({
  Value<DateTime> trainingDate,
  Value<String> status,
  Value<DateTime?> startedAt,
  Value<DateTime?> finishedAt,
  Value<DateTime> updatedAt,
  Value<int> rowid,
});

class $$TrainingsTableFilterComposer
    extends Composer<_$AppDatabase, $TrainingsTable> {
  $$TrainingsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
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

  ColumnFilters<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnFilters(column),
  );
}

class $$TrainingsTableOrderingComposer
    extends Composer<_$AppDatabase, $TrainingsTable> {
  $$TrainingsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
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

  ColumnOrderings<DateTime> get updatedAt => $composableBuilder(
    column: $table.updatedAt,
    builder: (column) => ColumnOrderings(column),
  );
}

class $$TrainingsTableAnnotationComposer
    extends Composer<_$AppDatabase, $TrainingsTable> {
  $$TrainingsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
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

  GeneratedColumn<DateTime> get updatedAt =>
      $composableBuilder(column: $table.updatedAt, builder: (column) => column);
}

class $$TrainingsTableTableManager
    extends
        RootTableManager<
          _$AppDatabase,
          $TrainingsTable,
          TrainingRow,
          $$TrainingsTableFilterComposer,
          $$TrainingsTableOrderingComposer,
          $$TrainingsTableAnnotationComposer,
          $$TrainingsTableCreateCompanionBuilder,
          $$TrainingsTableUpdateCompanionBuilder,
          (
            TrainingRow,
            BaseReferences<_$AppDatabase, $TrainingsTable, TrainingRow>,
          ),
          TrainingRow,
          PrefetchHooks Function()
        > {
  $$TrainingsTableTableManager(_$AppDatabase db, $TrainingsTable table)
    : super(
        TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$TrainingsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$TrainingsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$TrainingsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback:
              ({
                Value<DateTime> trainingDate = const Value.absent(),
                Value<String> status = const Value.absent(),
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingsCompanion(
                trainingDate: trainingDate,
                status: status,
                startedAt: startedAt,
                finishedAt: finishedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          createCompanionCallback:
              ({
                required DateTime trainingDate,
                required String status,
                Value<DateTime?> startedAt = const Value.absent(),
                Value<DateTime?> finishedAt = const Value.absent(),
                Value<DateTime> updatedAt = const Value.absent(),
                Value<int> rowid = const Value.absent(),
              }) => TrainingsCompanion.insert(
                trainingDate: trainingDate,
                status: status,
                startedAt: startedAt,
                finishedAt: finishedAt,
                updatedAt: updatedAt,
                rowid: rowid,
              ),
          withReferenceMapper: (p0) => p0
              .map(
                (e) => (
                  e.readTable<$TrainingsTable, TrainingRow>(table),
                  BaseReferences<_$AppDatabase, $TrainingsTable, TrainingRow>(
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

typedef $$TrainingsTableProcessedTableManager =
    ProcessedTableManager<
      _$AppDatabase,
      $TrainingsTable,
      TrainingRow,
      $$TrainingsTableFilterComposer,
      $$TrainingsTableOrderingComposer,
      $$TrainingsTableAnnotationComposer,
      $$TrainingsTableCreateCompanionBuilder,
      $$TrainingsTableUpdateCompanionBuilder,
      (
        TrainingRow,
        BaseReferences<_$AppDatabase, $TrainingsTable, TrainingRow>,
      ),
      TrainingRow,
      PrefetchHooks Function()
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
          PrefetchHooks Function({bool planId, bool exercisePhotosRefs})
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
              ({planId = false, exercisePhotosRefs = false}) {
                return PrefetchHooks(
                  db: db,
                  explicitlyWatchedTables: [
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
      PrefetchHooks Function({bool planId, bool exercisePhotosRefs})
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
  $$TrainingsTableTableManager get trainings =>
      $$TrainingsTableTableManager(_db, _db.trainings);
  $$TrainingPlansTableTableManager get trainingPlans =>
      $$TrainingPlansTableTableManager(_db, _db.trainingPlans);
  $$PlanExercisesTableTableManager get planExercises =>
      $$PlanExercisesTableTableManager(_db, _db.planExercises);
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
}
