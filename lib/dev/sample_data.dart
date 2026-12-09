import 'package:drift/drift.dart';
import 'package:health_force_mockup/shared/database/app_database.dart';
import 'package:uuid/uuid.dart';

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
  await _writeSamplePlans(database);
  await _writeSampleNights(database, lastMorning);
}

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
          // "Zaczynam sen" 15 minutes before falling asleep, the usual time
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

/// The plans A and B, unless any plan is stored already.
Future<void> _writeSamplePlans(AppDatabase database) async {
  final stored = await database.select(database.trainingPlans).get();
  if (stored.isNotEmpty) return;

  await database.batch((batch) {
    for (final (letter, focus, exercises) in _samplePlans) {
      batch.insert(
        database.trainingPlans,
        TrainingPlansCompanion.insert(id: letter, focus: focus),
      );
      batch.insertAll(database.planExercises, [
        for (final (position, (name, reps, howTo, videoUrl))
            in exercises.indexed)
          PlanExercisesCompanion.insert(
            id: const Uuid().v4(),
            planId: letter,
            position: position,
            name: name,
            sets: 3,
            reps: reps,
            howTo: howTo.join('\n'),
            videoUrl: Value(videoUrl),
            restSeconds: 90,
          ),
      ]);
    }
  });
}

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
