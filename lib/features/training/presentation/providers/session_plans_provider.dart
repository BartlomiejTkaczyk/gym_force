import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/domain/enums/set_rating.dart';
import 'package:health_force_mockup/shared/clock/today_provider.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

part 'session_plans_provider.g.dart';

/// The plans A and B to choose from on the training screen.
///
/// They are made up, with three earlier trainings each: the plans and
/// results are not read from the database yet.
@riverpod
List<SessionPlan> sessionPlans(Ref ref) {
  final today = ref.watch(todayProvider);
  DateTime daysAgo(int days) =>
      DateTime(today.year, today.month, today.day - days);

  return [
    for (final (letter, focus, ago, exercises) in _samplePlans)
      SessionPlan(
        letter: letter,
        focus: focus,
        lastDate: daysAgo(ago.first),
        exercises: [
          for (final (index, exercise) in exercises.indexed)
            SessionExercise(
              id: '$letter-$index',
              name: exercise.name,
              sets: 3,
              reps: exercise.reps,
              steps: exercise.steps,
              videoUrl: exercise.videoUrl,
              restSeconds: 90,
              photoCaptions: exercise.photos,
              history: [
                for (final (time, sets) in exercise.history.indexed)
                  PastExercise(
                    date: daysAgo(ago[time]),
                    sets: [
                      for (final (weightKg, reps, rating) in sets)
                        PastSet(weightKg: weightKg, reps: reps, rating: rating),
                    ],
                  ),
              ],
            ),
        ],
      ),
  ];
}

typedef _SampleExercise = ({
  String name,
  String reps,
  List<String> steps,
  String? videoUrl,
  List<String> photos,
  List<List<(double, int, SetRating)>> history,
});

const _e = SetRating.easy;
const _r = SetRating.right;
const _h = SetRating.hard;

/// Each plan: its letter, muscle groups, how many days ago it was done the
/// last three times, and its exercises with those three times.
const List<(String, String, List<int>, List<_SampleExercise>)> _samplePlans = [
  (
    'A',
    'Nogi, plecy, klatka',
    [4, 9, 14],
    [
      (
        name: 'Suwnica do nóg',
        reps: '8–10',
        steps: [
          'Usiądź głęboko – plecy i pośladki cały czas przy oparciu.',
          'Stopy na szerokość bioder, na środku platformy; kolana w linii stóp.',
          'Opuszczaj platformę powoli, aż kolana zegną się mniej więcej do 90°.',
          'Wypychaj całymi stopami i nie prostuj kolan do końca na górze.',
        ],
        videoUrl: null,
        photos: ['Pozycja startowa', 'Dół ruchu', 'Ustawienie stóp'],
        history: [
          [(80, 10, _r), (80, 10, _r), (80, 8, _r)],
          [(75, 10, _e), (75, 10, _e), (75, 10, _e)],
          [(75, 10, _r), (75, 9, _r), (75, 8, _r)],
        ],
      ),
      (
        name: 'Ściąganie drążka wyciągu górnego',
        reps: '10',
        steps: [
          'Złap drążek nachwytem, trochę szerzej niż barki; uda zablokuj pod wałkami.',
          'Lekko odchyl tułów i wypchnij klatkę do góry.',
          'Ściągaj drążek do górnej części klatki, prowadząc łokcie w dół.',
          'Wracaj powoli, aż ręce będą proste.',
        ],
        videoUrl: null,
        photos: ['Chwyt', 'Pozycja końcowa'],
        history: [
          [(35, 10, _r), (35, 9, _h), (35, 8, _h)],
          [(32.5, 10, _e), (32.5, 10, _e), (32.5, 9, _h)],
          [(32.5, 10, _r), (32.5, 9, _h), (30, 10, _e)],
        ],
      ),
      (
        name: 'Wyciskanie na maszynie',
        reps: '10',
        steps: [
          'Ustaw siedzisko tak, żeby uchwyty były na wysokości środka klatki.',
          'Ściągnij łopatki i przyciśnij je do oparcia.',
          'Wypychaj uchwyty przed siebie, bez prostowania łokci do końca.',
          'Wracaj powoli, aż poczujesz rozciągnięcie klatki.',
        ],
        videoUrl: null,
        photos: ['Pozycja startowa', 'Pozycja końcowa'],
        history: [
          [(25, 10, _r), (25, 10, _r), (25, 9, _h)],
          [(25, 10, _r), (25, 9, _h), (25, 8, _h)],
          [(22.5, 10, _e), (22.5, 10, _e), (22.5, 10, _e)],
        ],
      ),
      (
        name: 'Uginanie nóg leżąc',
        reps: '12',
        steps: [
          'Połóż się tak, żeby kolana były tuż za krawędzią ławki.',
          'Wałek oprzyj nad piętami; biodra dociśnij do ławki.',
          'Przyciągnij pięty do pośladków, nie odrywając bioder.',
          'Opuszczaj powoli – nie upuszczaj ciężaru.',
        ],
        videoUrl: 'https://youtube.com/shorts/aqMTux8iGOU',
        photos: ['Ustawienie wałka', 'Pozycja końcowa', 'Ustawienie maszyny'],
        history: [
          [(25, 12, _r), (25, 12, _r), (25, 10, _h)],
          [(25, 12, _r), (25, 11, _h), (25, 10, _h)],
          [(22.5, 12, _e), (22.5, 12, _e), (22.5, 12, _e)],
        ],
      ),
      (
        name: 'Odwodzenie nóg na maszynie',
        reps: '15',
        steps: [
          'Usiądź prosto, plecy przy oparciu, poduszki po zewnętrznej stronie kolan.',
          'Rozsuwaj nogi na zewnątrz, napinając pośladki.',
          'Zatrzymaj się na chwilę w pełnym rozwarciu.',
          'Wracaj powoli, tak żeby ciężarki nie uderzyły o siebie.',
        ],
        videoUrl: null,
        photos: ['Pozycja startowa'],
        history: [
          [(40, 15, _r), (40, 15, _r), (40, 14, _h)],
          [(40, 15, _r), (40, 13, _h), (40, 12, _h)],
          [(35, 15, _e), (35, 15, _e), (35, 15, _e)],
        ],
      ),
    ],
  ),
  (
    'B',
    'Pośladki, barki, plecy',
    [2, 7, 11],
    [
      (
        name: 'Hip thrust na maszynie',
        reps: '10',
        steps: [
          'Oprzyj łopatki o oparcie, pas maszyny ułóż na biodrach.',
          'Stopy na szerokość bioder; w górnej pozycji goleń jest pionowo.',
          'Wypchnij biodra w górę, mocno napinając pośladki.',
          'Broda lekko przy klatce – nie wyginaj dolnej części pleców.',
        ],
        videoUrl: null,
        photos: ['Pozycja startowa', 'Pozycja końcowa'],
        history: [
          [(50, 10, _r), (50, 10, _r), (50, 9, _h)],
          [(50, 10, _r), (50, 9, _h), (50, 8, _h)],
          [(45, 10, _e), (45, 10, _e), (45, 10, _e)],
        ],
      ),
      (
        name: 'Prostowanie nóg na maszynie',
        reps: '12',
        steps: [],
        videoUrl: null,
        photos: ['Ustawienie maszyny'],
        history: [
          [(30, 12, _r), (30, 12, _r), (30, 11, _h)],
          [(30, 12, _r), (30, 10, _h), (30, 10, _h)],
          [(27.5, 12, _e), (27.5, 12, _e), (27.5, 12, _e)],
        ],
      ),
      (
        name: 'Wyciskanie nad głowę na maszynie',
        reps: '10',
        steps: [],
        videoUrl: null,
        photos: [],
        history: [
          [(15, 10, _r), (15, 9, _h), (15, 8, _h)],
          [(15, 9, _h), (15, 8, _h), (12.5, 10, _e)],
          [(12.5, 10, _e), (12.5, 10, _e), (12.5, 10, _r)],
        ],
      ),
      (
        name: 'Wiosłowanie siedząc na maszynie',
        reps: '10',
        steps: [
          'Usiądź prosto, klatka oparta o podparcie.',
          'Ciągnij uchwyty do brzucha, z łokciami blisko tułowia.',
          'Na końcu ruchu ściągnij łopatki.',
          'Wracaj powoli do prostych rąk, bez garbienia się.',
        ],
        videoUrl: null,
        photos: ['Pozycja startowa', 'Pozycja końcowa'],
        history: [
          [(35, 10, _r), (35, 10, _r), (35, 10, _r)],
          [(32.5, 10, _e), (32.5, 10, _e), (32.5, 10, _e)],
          [(32.5, 10, _r), (32.5, 9, _h), (32.5, 8, _h)],
        ],
      ),
      (
        name: 'Rozpiętki na maszynie',
        reps: '12',
        steps: [],
        videoUrl: null,
        photos: [],
        // New in the plan: never done before.
        history: [],
      ),
    ],
  ),
];
