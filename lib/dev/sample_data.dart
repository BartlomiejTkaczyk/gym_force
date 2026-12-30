import 'package:drift/drift.dart';
import 'package:gym_force/dev/sample_photos.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/database/converters/calendar_date_converter.dart';
import 'package:gym_force/shared/preferences/preference_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:uuid/uuid.dart';

/// Bump this when new samples need to be added to existing demos.
const _sampleVersion = 1;

/// A browser can clear IndexedDB independently of shared preferences.
/// Check the singleton profile before trusting the saved version.
Future<void> prepareWebDemo(
  AppDatabase database,
  SharedPreferencesWithCache? preferences,
) async {
  const key = PreferenceKeys.demoDataVersion;
  if (preferences?.getInt(key) == _sampleVersion &&
      await database.select(database.userProfiles).getSingleOrNull() != null) {
    return;
  }
  await database.transaction(() => writeSampleData(database));
  await preferences?.setInt(key, _sampleVersion);
}

/// Stores sample data where nothing is stored yet; existing data stays as it
/// is. The app has no way to enter this data yet.
Future<void> writeSampleData(AppDatabase database) async {
  final lastMorning = _lastSampleMorning(DateTime.now());
  await database
      .into(database.userProfiles)
      .insert(
        UserProfilesCompanion.insert(
          firstName: 'Bartłomiej',
          lastName: 'Tkaczyk',
          // The day the first sample night ends.
          startDate: Value(
            DateTime(
              lastMorning.year,
              lastMorning.month,
              lastMorning.day - _sampleNights.first.$1,
            ),
          ),
        ),
        // The profile has one row; an existing one wins.
        mode: InsertMode.insertOrIgnore,
      );
  final exercises = await _writeSamplePlans(database);
  // Only with the sample plans written now: plans of the user's own get no
  // made-up results.
  if (exercises.isNotEmpty) await _writeSampleTrainings(database, exercises);
  await _writeSampleMeasurements(database);
  await _writeSampleNights(database, lastMorning);
  final now = DateTime.now();
  final today = DateTime(now.year, now.month, now.day);
  await _writeSampleSupplements(database, today);
  await _writeSampleWaterAndCalories(database, today);
}

/// The day [days] days before [day]. Counted in calendar days, so a change
/// of the clock cannot move it to another day.
DateTime _daysBefore(DateTime day, int days) =>
    DateTime(day.year, day.month, day.day - days);

/// The supplements, and which of them were taken on each of [_sampleFoodDays]
/// up to [today]; unless any supplement is stored already.
Future<void> _writeSampleSupplements(
  AppDatabase database,
  DateTime today,
) async {
  final stored = await (database.select(database.supplements)..limit(1)).get();
  if (stored.isNotEmpty) return;

  final ids = [for (final _ in _sampleSupplements) const Uuid().v4()];
  await database.batch((batch) {
    for (final (position, (name, dose, shape, color, reminder))
        in _sampleSupplements.indexed) {
      batch.insert(
        database.supplements,
        SupplementsCompanion.insert(
          id: ids[position],
          name: name,
          dose: dose,
          shape: shape,
          color: color,
          reminderMinuteOfDay: Value(reminder),
          position: position,
        ),
      );
    }
    for (final (daysAgo, _, _, _, _, _, skipped) in _sampleFoodDays) {
      for (final (position, id) in ids.indexed) {
        if (skipped.contains(position)) continue;
        batch.insert(
          database.supplementIntakes,
          SupplementIntakesCompanion.insert(
            supplementId: id,
            takenDate: _daysBefore(today, daysAgo),
          ),
        );
      }
    }
  });
}

/// The water drunk and the calories and macros eaten on each of
/// [_sampleFoodDays] up to [today]; unless any water or calories are stored
/// already.
Future<void> _writeSampleWaterAndCalories(
  AppDatabase database,
  DateTime today,
) async {
  final water = await (database.select(database.waterIntakes)..limit(1)).get();
  final nutrition = await (database.select(
    database.nutritionIntakes,
  )..limit(1)).get();
  if (water.isNotEmpty || nutrition.isNotEmpty) return;

  await database.batch((batch) {
    for (final (daysAgo, waterMl, kcal, protein, carbs, fat, _)
        in _sampleFoodDays) {
      final day = _daysBefore(today, daysAgo);
      batch.insert(
        database.waterIntakes,
        WaterIntakesCompanion.insert(intakeDate: day, drunkMl: waterMl),
      );
      batch.insert(
        database.nutritionIntakes,
        NutritionIntakesCompanion.insert(
          intakeDate: day,
          caloriesKcal: kcal,
          proteinGrams: protein,
          carbsGrams: carbs,
          fatGrams: fat,
        ),
      );
    }
  });
}

/// The sample supplements, in their order on the list: name, dose, shape,
/// colour, and the time of the reminder in minutes from midnight.
const _sampleSupplements = [
  ('Kreatyna', '5 g', 'scoop', 'violet', 8 * 60),
  ('Witamina D3', '1 kapsułka', 'softgel', 'amber', 9 * 60),
  ('Omega-3', '2 kapsułki', 'softgel', 'sky', 20 * 60),
  ('Magnez', '1 tabletka', 'tablet', 'teal', null),
];

/// Each sample day of Jedzenie, oldest first: days before today, the water
/// drunk in ml, the calories, the protein, carbs and fat eaten in grams, and
/// the supplements not taken, by their place on the list. Two past days miss
/// a goal; today is half done.
const _sampleFoodDays = [
  (7, 2250, 2180, 141, 243, 70, <int>[]),
  (6, 2000, 2310, 146, 262, 73, <int>[]),
  (5, 1750, 2090, 132, 236, 66, <int>[]),
  (4, 2500, 2240, 143, 251, 71, <int>[]),
  (3, 2000, 2150, 137, 241, 68, [2]),
  (2, 2250, 2230, 142, 252, 70, <int>[]),
  (1, 2000, 2200, 140, 249, 70, <int>[]),
  (0, 1000, 1240, 82, 131, 41, [1, 2, 3]),
];

/// The day the last sample night ends at 6:50: today, or yesterday when it is
/// not 6:50 yet.
DateTime _lastSampleMorning(DateTime now) {
  final day = now.hour * 60 + now.minute < 410 ? now.day - 1 : now.day;
  return DateTime(now.year, now.month, day);
}

/// The last seven nights, rated, and last night, not rated yet, unless any
/// night is stored already. Last night ends on [lastMorning].
Future<void> _writeSampleNights(
  AppDatabase database,
  DateTime lastMorning,
) async {
  final stored = await (database.select(database.nights)..limit(1)).get();
  if (stored.isNotEmpty) return;

  DateTime at(int daysAgo, int minutes) => DateTime(
    lastMorning.year,
    lastMorning.month,
    lastMorning.day - daysAgo,
  ).add(Duration(minutes: minutes));

  await database.batch((batch) {
    batch.insertAll(database.nights, [
      for (final (daysAgo, asleep, woke, rating) in _sampleNights)
        NightsCompanion.insert(
          id: const Uuid().v4(),
          // "Idę spać" 15 minutes before falling asleep, the usual time
          // to fall asleep.
          markedAt: at(daysAgo, asleep - 15),
          wokeAt: Value(at(daysAgo, woke)),
          rating: Value(rating),
        ),
    ]);
  });
}

/// Each night, oldest first: days before last night's morning, falling
/// asleep and waking up as minutes from that morning's midnight (-10 is 23:50
/// the evening before), and how it felt.
const _sampleNights = [
  (7, -10, 7 * 60 + 20, 'good'),
  (6, 10, 8 * 60 + 25, 'good'),
  (5, -25, 6 * 60 + 45, 'normal'),
  (4, 40, 6 * 60 + 50, 'bad'),
  (3, -40, 7 * 60, 'good'),
  (2, -15, 6 * 60 + 55, 'normal'),
  (1, 5, 7 * 60 + 10, 'good'),
  (0, -30, 6 * 60 + 50, null),
];

/// Six weeks of body measurements up to today, with the KPI plan started on
/// their first day; unless the KPI settings were changed or anything was
/// measured.
///
/// The weight comes every second day, the circumferences once a week, and
/// two drawn body photos every second week.
Future<void> _writeSampleMeasurements(AppDatabase database) async {
  final settings = await database.select(database.kpiSettings).get();
  final weights = await (database.select(
    database.weightMeasurements,
  )..limit(1)).get();
  final circumferences = await (database.select(
    database.circumferenceMeasurements,
  )..limit(1)).get();
  final photos =
      await (database.selectOnly(database.progressPhotos)
            ..addColumns([database.progressPhotos.id])
            ..limit(1))
          .get();
  if (settings.isNotEmpty ||
      weights.isNotEmpty ||
      circumferences.isNotEmpty ||
      photos.isNotEmpty) {
    return;
  }

  final now = DateTime.now();
  final start = DateTime(now.year, now.month, now.day - _samplePlanDays);
  DateTime dayOf(int days) =>
      DateTime(start.year, start.month, start.day + days);

  await database.batch((batch) {
    batch.insert(
      database.kpiSettings,
      // The rest as the settings are until the user changes them.
      KpiSettingsCompanion.insert(
        planStartDate: Value(start),
        steadyWeightGrams: 500,
        slightLossGrams: 1000,
        weightPeriodWeeks: 4,
        // Monday, Wednesday, Friday and Sunday; Monday is bit 0.
        weighDays: 1 | 1 << 2 | 1 << 4 | 1 << 6,
        waistPeriodWeeks: 4,
        waistLossMinMm: 5,
        waistLossMaxMm: 20,
        waistEveryDays: 14,
        circumferenceGainMinMm: 5,
        circumferenceGainMaxMm: 10,
        circumferencePeriodWeeks: 12,
        circumferenceEveryDays: 28,
        showPreviousPhotos: false,
        photosEveryDays: 14,
      ),
    );
    for (final (index, kg) in _sampleWeightsKg.indexed) {
      batch.insert(
        database.weightMeasurements,
        WeightMeasurementsCompanion.insert(
          measurementDate: dayOf(index * 2),
          weightGrams: (kg * 1000).round(),
        ),
      );
    }
    for (final MapEntry(key: part, value: lengths)
        in _sampleCircumferencesCm.entries) {
      for (final (week, cm) in lengths.indexed) {
        batch.insert(
          database.circumferenceMeasurements,
          CircumferenceMeasurementsCompanion.insert(
            measurementDate: dayOf(week * 7),
            bodyPart: part,
            lengthMm: (cm * 10).round(),
          ),
        );
      }
    }
    for (var days = 0; days <= _samplePlanDays; days += 14) {
      for (final (position, image) in [
        sampleFrontPhoto,
        sampleSidePhoto,
      ].indexed) {
        batch.insert(
          database.progressPhotos,
          ProgressPhotosCompanion.insert(
            id: const Uuid().v4(),
            photoDate: dayOf(days),
            position: position,
            image: image,
          ),
        );
      }
    }
  });
}

/// The sample KPI plan started this many days before today: today is the
/// first day of its week 7.
const _samplePlanDays = 42;

/// The sample weigh-ins, every second day from the start of the plan.
const _sampleWeightsKg = [
  72.4, 72.2, 72.6, 72.1, 72.3, 72.0, 71.9, 72.1, 71.8, 71.7, 71.9, //
  71.6, 71.5, 71.7, 71.6, 71.8, 71.4, 71.3, 71.5, 71.2, 71.1,
];

/// The sample circumferences of each body part, once a week from the start
/// of the plan.
const _sampleCircumferencesCm = {
  'waist': [87.4, 86.6, 85.9, 84.9, 83.8, 82.7],
  'arm': [31.5, 31.6, 31.4, 31.6, 31.5, 31.8],
  'chest': [96.0, 95.8, 95.6, 95.5, 95.1, 94.7],
  'thigh': [56.0, 55.8, 55.5, 55.1, 54.6, 54.0],
};

/// Six trainings done in the two weeks before this one, A and B in turn,
/// with every set of [exercises] saved; unless any training was logged
/// before this week, or any has a plan chosen. Unless the user set a week,
/// their days, Monday, Wednesday and Friday, become the days of the first
/// of the two weeks, which the weeks after it follow.
Future<void> _writeSampleTrainings(
  AppDatabase database,
  List<_SampleExercise> exercises,
) async {
  final now = DateTime.now();
  final monday = DateTime(now.year, now.month, now.day - (now.weekday - 1));
  final logs = database.trainingLogs;
  final stored =
      await (database.select(logs)
            ..where(
              (row) =>
                  row.trainingDate.isSmallerThanValue(
                    const CalendarDateConverter().toSql(monday),
                  ) |
                  row.planId.isNotNull(),
            )
            ..limit(1))
          .get();
  if (stored.isNotEmpty) return;
  final weeks = await (database.select(
    database.weeklyTrainingSchedules,
  )..limit(1)).get();
  final firstWeek = DateTime(monday.year, monday.month, monday.day - 14);

  await database.batch((batch) {
    if (weeks.isEmpty) {
      batch
        ..insert(
          database.weeklyTrainingSchedules,
          WeeklyTrainingSchedulesCompanion.insert(
            weekStartDate: firstWeek,
            trainingCount: _sampleTrainingCount,
          ),
        )
        ..insertAll(database.scheduledTrainingDays, [
          for (final weekday in _sampleTrainingDays)
            ScheduledTrainingDaysCompanion.insert(
              weekStartDate: firstWeek,
              weekday: weekday,
              startMinuteOfDay: 18 * 60,
            ),
        ]);
    }
    for (final (daysBefore, letter, age) in _sampleTrainings) {
      final day = DateTime(monday.year, monday.month, monday.day - daysBefore);
      final startedAt = day.add(const Duration(hours: 18));
      final logId = const Uuid().v4();
      final planExercises = [
        for (final exercise in exercises)
          if (exercise.planId == letter) exercise,
      ];

      batch.insert(
        logs,
        TrainingLogsCompanion.insert(
          id: logId,
          trainingDate: day,
          status: 'done',
          startedAt: Value(startedAt),
          finishedAt: Value(startedAt.add(const Duration(minutes: 65))),
          planId: Value(letter),
        ),
      );
      for (final (index, exercise) in planExercises.indexed) {
        final weights = _sampleWeights[letter]!;
        final kg = weights[index % weights.length] - 2.5 * age;
        for (var set = 0; set < _sampleSets; set++) {
          final isLast = set == _sampleSets - 1;
          final savedAt = startedAt.add(
            Duration(minutes: 5 + index * 12 + set * 3),
          );
          batch.insert(
            database.trainingSetsLog,
            TrainingSetsLogCompanion.insert(
              trainingLogId: logId,
              exerciseId: exercise.id,
              position: set,
              weightGrams: (kg * 1000).round(),
              reps: isLast ? exercise.reps - 1 : exercise.reps,
              rating: Value(_sampleRatings[age][set % 3]),
              savedAt: savedAt,
              restEndsAt: Value(
                isLast
                    ? null
                    : savedAt.add(const Duration(seconds: _sampleRestSeconds)),
              ),
            ),
          );
        }
      }
    }
  });
}

/// The trainings of a sample week, one of them without a day.
const _sampleTrainingCount = 4;

/// The days of the sample trainings, at 18:00.
const _sampleTrainingDays = [
  DateTime.monday,
  DateTime.wednesday,
  DateTime.friday,
];

/// Each training: days before this Monday, its plan, and how many trainings
/// of that plan came after it, which makes it a little lighter.
const _sampleTrainings = [
  (14, 'A', 2),
  (12, 'B', 2),
  (10, 'A', 1),
  (7, 'B', 1),
  (5, 'A', 0),
  (3, 'B', 0),
];

/// The weight of each exercise of a plan in its latest sample training.
const _sampleWeights = {
  'A': [80.0, 45.0, 30.0, 25.0, 40.0],
  'B': [60.0, 35.0, 20.0, 40.0, 25.0],
};

/// How the three sets felt, from the latest training back.
const _sampleRatings = [
  ['right', 'right', 'hard'],
  ['easy', 'right', 'right'],
  ['easy', 'easy', 'right'],
];

/// The plans A and B, unless any plan is stored already. Gives the
/// exercises written, none when the plans were there.
Future<List<_SampleExercise>> _writeSamplePlans(AppDatabase database) async {
  final stored = await database.select(database.trainingPlans).get();
  if (stored.isNotEmpty) return const [];

  final written = <_SampleExercise>[];
  await database.batch((batch) {
    for (final (letter, focus, exercises) in _samplePlans) {
      batch.insert(
        database.trainingPlans,
        TrainingPlansCompanion.insert(id: letter, focus: focus),
      );
      for (final (position, (name, reps, howTo, videoUrl))
          in exercises.indexed) {
        final id = const Uuid().v4();
        batch.insert(
          database.planExercises,
          PlanExercisesCompanion.insert(
            id: id,
            planId: letter,
            position: position,
            name: name,
            sets: _sampleSets,
            reps: reps,
            howTo: howTo.join('\n'),
            videoUrl: Value(videoUrl),
            restSeconds: _sampleRestSeconds,
          ),
        );
        // The sample repetitions all end with a number: '8–10', '12'.
        final top = int.parse(RegExp(r'\d+$').firstMatch(reps)![0]!);
        written.add((id: id, planId: letter, reps: top));
      }
    }
  });
  return written;
}

/// An exercise of a sample plan: its id, its plan and the most repetitions
/// it asks for.
typedef _SampleExercise = ({String id, String planId, int reps});

/// The sets of each sample exercise.
const _sampleSets = 3;

/// The rest after each set of a sample exercise.
const _sampleRestSeconds = 90;

/// Each plan: its letter, muscle groups and exercises (name, repetitions,
/// steps and film), all with 3 sets.
const _samplePlans = [
  (
    'A',
    'Nogi, plecy, klatka',
    [
      (
        'Suwnica do nóg',
        '8–10',
        [
          'Usiądź głęboko – plecy i pośladki cały czas przy oparciu.',
          'Stopy na szerokość bioder, na środku platformy; kolana w linii stóp.',
          'Opuszczaj platformę powoli, aż kolana zegną się mniej więcej do 90°.',
          'Wypychaj całymi stopami i nie prostuj kolan do końca na górze.',
        ],
        null,
      ),
      (
        'Ściąganie drążka wyciągu górnego',
        '10',
        [
          'Złap drążek nachwytem, trochę szerzej niż barki; uda zablokuj pod wałkami.',
          'Lekko odchyl tułów i wypchnij klatkę do góry.',
          'Ściągaj drążek do górnej części klatki, prowadząc łokcie w dół.',
          'Wracaj powoli, aż ręce będą proste.',
        ],
        null,
      ),
      (
        'Wyciskanie na maszynie',
        '10',
        [
          'Ustaw siedzisko tak, żeby uchwyty były na wysokości środka klatki.',
          'Ściągnij łopatki i przyciśnij je do oparcia.',
          'Wypychaj uchwyty przed siebie, bez prostowania łokci do końca.',
          'Wracaj powoli, aż poczujesz rozciągnięcie klatki.',
        ],
        null,
      ),
      (
        'Uginanie nóg leżąc',
        '12',
        [
          'Połóż się tak, żeby kolana były tuż za krawędzią ławki.',
          'Wałek oprzyj nad piętami; biodra dociśnij do ławki.',
          'Przyciągnij pięty do pośladków, nie odrywając bioder.',
          'Opuszczaj powoli – nie upuszczaj ciężaru.',
        ],
        'https://youtube.com/shorts/aqMTux8iGOU',
      ),
      (
        'Odwodzenie nóg na maszynie',
        '15',
        [
          'Usiądź prosto, plecy przy oparciu, poduszki po zewnętrznej stronie kolan.',
          'Rozsuwaj nogi na zewnątrz, napinając pośladki.',
          'Zatrzymaj się na chwilę w pełnym rozwarciu.',
          'Wracaj powoli, tak żeby ciężarki nie uderzyły o siebie.',
        ],
        null,
      ),
    ],
  ),
  (
    'B',
    'Pośladki, barki, plecy',
    [
      (
        'Hip thrust na maszynie',
        '10',
        [
          'Oprzyj łopatki o oparcie, pas maszyny ułóż na biodrach.',
          'Stopy na szerokość bioder; w górnej pozycji goleń jest pionowo.',
          'Wypchnij biodra w górę, mocno napinając pośladki.',
          'Broda lekko przy klatce – nie wyginaj dolnej części pleców.',
        ],
        null,
      ),
      ('Prostowanie nóg na maszynie', '12', <String>[], null),
      ('Wyciskanie nad głowę na maszynie', '10', <String>[], null),
      (
        'Wiosłowanie siedząc na maszynie',
        '10',
        [
          'Usiądź prosto, klatka oparta o podparcie.',
          'Ciągnij uchwyty do brzucha, z łokciami blisko tułowia.',
          'Na końcu ruchu ściągnij łopatki.',
          'Wracaj powoli do prostych rąk, bez garbienia się.',
        ],
        null,
      ),
      ('Rozpiętki na maszynie', '12', <String>[], null),
    ],
  ),
];
