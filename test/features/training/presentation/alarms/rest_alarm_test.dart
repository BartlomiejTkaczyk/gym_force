import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/training/di/rest_chime_provider.dart';
import 'package:gym_force/features/training/di/rest_reminder_provider.dart';
import 'package:gym_force/features/training/di/training_session_repository_provider.dart';
import 'package:gym_force/features/training/domain/entities/session_plan.dart';
import 'package:gym_force/features/training/domain/entities/training_session.dart';
import 'package:gym_force/features/training/domain/enums/set_rating.dart';
import 'package:gym_force/features/training/domain/ports/rest_chime.dart';
import 'package:gym_force/features/training/domain/ports/rest_reminder.dart';
import 'package:gym_force/features/training/domain/repositories/training_session_repository.dart';
import 'package:gym_force/features/training/presentation/alarms/rest_alarm.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/l10n/di/chosen_language_provider.dart';
import 'package:gym_force/shared/l10n/di/language_choice_repository_provider.dart';
import 'package:gym_force/shared/l10n/di/phone_locales_provider.dart';
import 'package:gym_force/shared/l10n/domain/enums/language_choice.dart';
import 'package:material_ui/material_ui.dart';

import '../../../../support/memory_language_choice_repository.dart';

final class _CountingChime implements RestChime {
  int plays = 0;

  @override
  Future<Result<void>> play() async {
    plays++;
    return const Ok(null);
  }
}

final class _RecordingReminder implements RestReminder {
  final calls = <String>[];
  final names = <String>[];
  DateTime? at;
  String? title;
  String? body;

  @override
  Future<Result<void>> changeName({
    required String name,
    required String description,
  }) async {
    calls.add('name');
    names.add(name);
    return const Ok(null);
  }

  @override
  Future<Result<void>> requestPermission() async {
    calls.add('permission');
    return const Ok(null);
  }

  @override
  Future<Result<void>> schedule({
    required DateTime at,
    required String title,
    required String body,
  }) async {
    calls.add('schedule');
    this.at = at;
    this.title = title;
    this.body = body;
    return const Ok(null);
  }

  @override
  Future<Result<void>> cancel() async {
    calls.add('cancel');
    return const Ok(null);
  }
}

/// Gives the training put in [sessions]; nothing else is called.
final class _SessionRepository implements TrainingSessionRepository {
  final sessions = StreamController<TrainingSession?>.broadcast();

  @override
  Stream<TrainingSession?> watchSession(DateTime date) => sessions.stream;

  @override
  Stream<List<SessionPlan>> watchPlans(DateTime today) =>
      throw UnimplementedError();

  @override
  Future<Result<void>> choosePlan(DateTime date, SessionPlan plan) =>
      throw UnimplementedError();

  @override
  Future<Result<void>> saveOpenExercise(String sessionId, String exerciseId) =>
      throw UnimplementedError();

  @override
  Future<Result<void>> saveSet(
    String sessionId,
    String exerciseId,
    int index, {
    required double weightKg,
    required int reps,
    required DateTime savedAt,
    required DateTime? restEndsAt,
  }) => throw UnimplementedError();

  @override
  Future<Result<void>> saveRating(
    String sessionId,
    String exerciseId,
    int index,
    SetRating rating,
  ) => throw UnimplementedError();

  @override
  Future<Result<void>> saveRestEnd(
    String sessionId,
    String exerciseId,
    int index,
    DateTime endsAt,
  ) => throw UnimplementedError();

  @override
  Future<Result<Uint8List?>> readPhotoImage(String photoId) =>
      throw UnimplementedError();
}

const _legPress = SessionExercise(
  id: 'leg-press',
  name: 'Suwnica',
  sets: 3,
  reps: '10',
  restSeconds: 90,
);

/// A training whose rest after the first set ends at [endsAt].
TrainingSession _resting(DateTime endsAt) => TrainingSession(
  id: 'session',
  plan: const SessionPlan(letter: 'A', focus: '', exercises: [_legPress]),
  logs: {
    _legPress.id: ExerciseLog(
      sets: [
        const LoggedSet(weightKg: 60, reps: 10),
        const LoggedSet(),
        const LoggedSet(),
      ],
      rests: [
        SetRest(
          startedAt: endsAt.subtract(const Duration(seconds: 90)),
          endsAt: endsAt,
        ),
        null,
      ],
    ),
  },
);

void main() {
  late _CountingChime chime;
  late _RecordingReminder reminder;
  late _SessionRepository repository;

  // The rest is measured with the real clock, which stands still while
  // the test's timers run: a rest a minute long ends only on pump.
  const rest = Duration(minutes: 1);

  Future<void> pumpAlarm(WidgetTester tester) async {
    chime = _CountingChime();
    reminder = _RecordingReminder();
    repository = _SessionRepository();
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          restChimeProvider.overrideWithValue(chime),
          restReminderProvider.overrideWithValue(reminder),
          trainingSessionRepositoryProvider.overrideWithValue(repository),
          todayProvider.overrideWithValue(DateTime(2026, 12, 16)),
          languageChoiceRepositoryProvider.overrideWithValue(
            MemoryLanguageChoiceRepository(),
          ),
          phoneLocalesProvider.overrideWithValue(const [Locale('pl')]),
        ],
        child: const RestAlarm(child: SizedBox()),
      ),
    );
  }

  Future<void> show(WidgetTester tester, TrainingSession? session) async {
    repository.sessions.add(session);
    // One frame for the training to reach the provider, one to build.
    await tester.pump();
    await tester.pump();
  }

  Future<void> goAway(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
  }

  Future<void> comeBack(WidgetTester tester) async {
    for (final state in [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await tester.pump();
  }

  tearDown(() {
    // The binding keeps the state between tests.
    TestWidgetsFlutterBinding.instance.handleAppLifecycleStateChanged(
      AppLifecycleState.resumed,
    );
  });

  testWidgets('rings in the app when a rest runs out', (tester) async {
    await pumpAlarm(tester);
    await show(tester, _resting(DateTime.now().add(rest)));

    expect(reminder.calls, ['cancel', 'name', 'permission']);
    await tester.pump(rest - const Duration(seconds: 1));
    expect(chime.plays, 0);
    await tester.pump(const Duration(seconds: 1));
    expect(chime.plays, 1);
    expect(reminder.calls, isNot(contains('schedule')));
  });

  testWidgets('stays quiet for a rest ended with "Pomiń"', (tester) async {
    await pumpAlarm(tester);
    await show(tester, _resting(DateTime.now().add(rest)));

    await show(tester, _resting(DateTime.now()));
    await tester.pump(rest);

    expect(chime.plays, 0);
  });

  testWidgets('rings at the new end of a rest made longer', (tester) async {
    await pumpAlarm(tester);
    await show(tester, _resting(DateTime.now().add(rest)));

    await show(tester, _resting(DateTime.now().add(rest * 2)));
    await tester.pump(rest);
    expect(chime.plays, 0);
    await tester.pump(rest);
    expect(chime.plays, 1);
  });

  testWidgets('away from the app, notifies instead and takes it back on '
      'return', (tester) async {
    await pumpAlarm(tester);
    final endsAt = DateTime.now().add(rest);
    await show(tester, _resting(endsAt));

    await goAway(tester);
    expect(reminder.calls.where((call) => call == 'schedule'), hasLength(1));
    expect(reminder.at, endsAt);
    expect(reminder.title, 'Koniec przerwy');
    expect(reminder.body, 'Czas na serię 2: Suwnica.');

    await tester.pump(rest);
    expect(chime.plays, 0);

    await comeBack(tester);
    expect(reminder.calls.last, 'cancel');
  });

  testWidgets('back in the app before the end, rings there', (tester) async {
    await pumpAlarm(tester);
    await show(tester, _resting(DateTime.now().add(rest)));

    await goAway(tester);
    await comeBack(tester);
    expect(reminder.calls.last, 'cancel');

    await tester.pump(rest);
    expect(chime.plays, 1);
  });

  testWidgets('without a rest going on, notifies nothing', (tester) async {
    await pumpAlarm(tester);
    await show(tester, null);

    await goAway(tester);
    await comeBack(tester);

    expect(reminder.calls, ['cancel', 'name']);
    expect(chime.plays, 0);
  });

  testWidgets("names the notifications in the app's language, again when "
      'it changes', (tester) async {
    await pumpAlarm(tester);
    expect(reminder.names, ['Koniec przerwy']);

    await ProviderScope.containerOf(tester.element(find.byType(SizedBox)))
        .read(chosenLanguageProvider.notifier)
        .choose(LanguageChoice.english);
    await tester.pump();

    expect(reminder.names, ['Koniec przerwy', 'End of rest']);
  });
}
