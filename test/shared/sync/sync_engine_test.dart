import 'package:drift/drift.dart' hide isNotNull, isNull;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/core/errors/app_error.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/database/app_database.dart';
import 'package:gym_force/shared/sync/domain/ports/sync_remote.dart';
import 'package:gym_force/shared/sync/infrastructure/drift_sync_store.dart';
import 'package:gym_force/shared/sync/infrastructure/sync_engine.dart';

import '../../support/fake_sync_remote.dart';

void main() {
  // Several devices of one account are open at once on purpose.
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;

  late AppDatabase phone;
  late FakeSyncRemote server;
  late SyncEngine engine;

  /// A device with an empty database and its exchange with [server].
  (AppDatabase, SyncEngine) newDevice() {
    final database = AppDatabase(NativeDatabase.memory());
    addTearDown(database.close);
    final engine = SyncEngine(store: DriftSyncStore(database), remote: server);
    return (database, engine);
  }

  setUp(() {
    phone = AppDatabase(NativeDatabase.memory());
    addTearDown(phone.close);
    server = FakeSyncRemote(phone);
    engine = SyncEngine(store: DriftSyncStore(phone), remote: server);
  });

  final day = DateTime(2026, 12, 14);
  // Whole seconds, as the database keeps them.
  final now = DateTime.fromMillisecondsSinceEpoch(
    DateTime.now().millisecondsSinceEpoch ~/ 1000 * 1000,
  );
  final earlier = now.subtract(const Duration(hours: 1));
  final later = now.add(const Duration(hours: 1));

  Future<void> setWater(
    AppDatabase database,
    int ml, {
    DateTime? at,
    DateTime? on,
  }) => database
      .into(database.waterIntakes)
      .insert(
        WaterIntakesCompanion.insert(
          intakeDate: on ?? day,
          drunkMl: ml,
          updatedAt: Value(at ?? now),
        ),
        mode: InsertMode.insertOrReplace,
      );

  Future<int?> waterOf(AppDatabase database) async {
    final row = await database.select(database.waterIntakes).getSingleOrNull();
    return row?.drunkMl;
  }

  /// The day's water as the server takes it.
  RemoteRow remoteWater(
    int? ml, {
    required DateTime at,
    bool deleted = false,
  }) => {
    'intake_date': '2026-12-14',
    'drunk_ml': ml,
    'updated_at': at.toUtc().toIso8601String(),
    'deleted_at': deleted ? at.toUtc().toIso8601String() : null,
  };

  Future<int> queueLength(AppDatabase database) async =>
      (await database.select(database.syncChanges).get()).length;

  Future<void> sync([SyncEngine? device]) async {
    final result = await (device ?? engine).synchronize('account');
    expect(result, isA<Ok<DateTime>>());
  }

  Future<void> addPlanWithExercise(AppDatabase database) async {
    await database
        .into(database.trainingPlans)
        .insert(TrainingPlansCompanion.insert(id: 'A', focus: 'Nogi'));
    await database
        .into(database.planExercises)
        .insert(
          PlanExercisesCompanion.insert(
            id: 'exercise',
            planId: 'A',
            position: 0,
            name: 'Suwnica',
            sets: 3,
            reps: '10',
            howTo: '',
            restSeconds: 90,
          ),
        );
  }

  group('sending', () {
    test('the first exchange sends what the device already holds', () async {
      await setWater(phone, 500);
      await addPlanWithExercise(phone);

      await sync();

      expect(server.rowsOf('water_intakes').single, {
        'intake_date': '2026-12-14',
        'drunk_ml': 500,
        'updated_at': now.toUtc().toIso8601String(),
        'deleted_at': null,
        'server_seq': isA<int>(),
      });
      // The plan before the exercise that points at it.
      expect(
        [for (final push in server.pushes) push.table],
        ['training_plans', 'plan_exercises', 'water_intakes'],
      );
      expect(await queueLength(phone), 0);
    });

    test('a later change is sent alone', () async {
      await setWater(phone, 500);
      await addPlanWithExercise(phone);
      await sync();
      server.pushes.clear();

      await setWater(phone, 750, at: later);
      await sync();

      expect(server.pushes.single.table, 'water_intakes');
      expect(server.rowsOf('water_intakes').single['drunk_ml'], 750);
    });

    test('nothing is sent when nothing changed', () async {
      await setWater(phone, 500);
      await sync();
      server.pushes.clear();

      // The device's own row comes back from the server and changes
      // nothing, so it is not queued again.
      await sync();
      await sync();

      expect(server.pushes, isEmpty);
      expect(await queueLength(phone), 0);
    });

    test('a deleted row is sent as deleted, with nothing in it', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      await phone.delete(phone.waterIntakes).go();
      await sync();

      final row = server.rowsOf('water_intakes').single;
      expect(row['intake_date'], '2026-12-14');
      expect(row['drunk_ml'], isNull);
      expect(row['deleted_at'], isNotNull);
      expect(row['updated_at'], row['deleted_at']);
    });

    test('a deletion leaves only the key on the server', () async {
      await server.put('water_intakes', {
        ...remoteWater(500, at: earlier),
        'added_by_a_newer_app': 'x',
      });
      await sync();

      await phone.delete(phone.waterIntakes).go();
      await sync();

      expect(
        server.rowsOf('water_intakes').single.keys,
        unorderedEquals([
          'intake_date',
          'updated_at',
          'deleted_at',
          'server_seq',
        ]),
      );
    });

    test('each kind of value is sent as JSON has it', () async {
      await phone
          .into(phone.kpiSettings)
          .insert(
            KpiSettingsCompanion.insert(
              planStartDate: Value(DateTime(2026, 11, 2)),
              steadyWeightGrams: 500,
              slightLossGrams: 1000,
              weightPeriodWeeks: 4,
              weighDays: 85,
              waistPeriodWeeks: 4,
              waistLossMinMm: 5,
              waistLossMaxMm: 20,
              waistEveryDays: 14,
              circumferenceGainMinMm: 5,
              circumferenceGainMaxMm: 10,
              circumferencePeriodWeeks: 12,
              circumferenceEveryDays: 28,
              showPreviousPhotos: true,
              photosEveryDays: 14,
            ),
          );
      await phone
          .into(phone.nights)
          .insert(
            NightsCompanion.insert(
              id: 'night',
              markedAt: DateTime.utc(2026, 12, 13, 22, 10),
            ),
          );

      await sync();

      final settings = server.rowsOf('kpi_settings').single;
      expect(settings['id'], 1);
      expect(settings['plan_start_date'], '2026-11-02');
      expect(settings['show_previous_photos'], true);
      final night = server.rowsOf('nights').single;
      expect(night['marked_at'], '2026-12-13T22:10:00.000Z');
      expect(night['woke_at'], isNull);
    });

    test('a failed exchange keeps the queue for the next one', () async {
      await setWater(phone, 500);
      server.failure = const NetworkError();

      final result = await engine.synchronize('account');

      expect(result, isA<Err<DateTime>>());
      expect((result as Err<DateTime>).error, isA<NetworkError>());
      expect(await queueLength(phone), 1);

      server.failure = null;
      await sync();
      expect(server.rowsOf('water_intakes').single['drunk_ml'], 500);
    });

    test('a row changed while it was being sent stays queued', () async {
      final store = DriftSyncStore(phone);
      await store.bind('account');
      await setWater(phone, 500);
      final sent = await store.readChanges('water_intakes');

      await setWater(phone, 750, at: later);
      await store.clearChanges(sent);

      expect(await queueLength(phone), 1);
    });
  });

  group('taking', () {
    test('rows of the server are stored and not sent back', () async {
      await server.put('water_intakes', remoteWater(500, at: now));

      await sync();

      final row = await phone.select(phone.waterIntakes).getSingle();
      expect(row.intakeDate, day);
      expect(row.drunkMl, 500);
      expect(row.updatedAt, now);
      expect(server.pushes, isEmpty);
      expect(await queueLength(phone), 0);
    });

    test('a row taken once is not asked for again', () async {
      await server.put('water_intakes', remoteWater(500, at: earlier));
      await sync();

      // Changed here without the queue knowing: only a row that comes
      // again from the server could undo it.
      await phone.customStatement('UPDATE water_intakes SET drunk_ml = 1');
      await sync();

      expect(await waterOf(phone), 1);
    });

    test('a newer row of the server replaces the local one', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      await server.put('water_intakes', remoteWater(900, at: now));
      await sync();

      expect(await waterOf(phone), 900);
    });

    test('a newer local change stays and is sent', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      await server.put('water_intakes', remoteWater(900, at: now));
      await setWater(phone, 700, at: later);
      await sync();

      expect(await waterOf(phone), 700);
      expect(server.rowsOf('water_intakes').single['drunk_ml'], 700);
    });

    test('an older local change gives way and is not sent', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      await setWater(phone, 700, at: now);
      await server.put('water_intakes', remoteWater(900, at: later));
      server.pushes.clear();
      await sync();

      expect(await waterOf(phone), 900);
      expect(server.pushes, isEmpty);
      expect(await queueLength(phone), 0);
    });

    test(
      'of two changes of the same second, the one waiting here stays',
      () async {
        await setWater(phone, 500, at: earlier);
        await sync();

        await setWater(phone, 700, at: now);
        await server.put('water_intakes', remoteWater(900, at: now));
        await sync();

        expect(await waterOf(phone), 700);
        expect(server.rowsOf('water_intakes').single['drunk_ml'], 700);
      },
    );

    test('a row deleted on the server is deleted here', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      await server.put(
        'water_intakes',
        remoteWater(null, at: now, deleted: true),
      );
      await sync();

      expect(await waterOf(phone), isNull);
      expect(await queueLength(phone), 0);
    });

    test('a deletion on the server takes the pointing rows along', () async {
      await addPlanWithExercise(phone);
      await sync();

      await server.put('training_plans', {
        'id': 'A',
        'focus': null,
        'updated_at': later.toUtc().toIso8601String(),
        'deleted_at': later.toUtc().toIso8601String(),
      });
      await sync();

      expect(await phone.select(phone.planExercises).get(), isEmpty);
    });

    test('a row deleted here later is not brought back', () async {
      await setWater(phone, 500, at: earlier);
      await sync();

      // Changed on another device an hour ago, deleted here just now.
      await server.put('water_intakes', remoteWater(900, at: earlier));
      await phone.delete(phone.waterIntakes).go();
      await sync();

      expect(await waterOf(phone), isNull);
      expect(server.rowsOf('water_intakes').single['deleted_at'], isNotNull);
    });

    test(
      'a row changed elsewhere after it was deleted here comes back',
      () async {
        await setWater(phone, 500, at: earlier);
        await sync();

        await phone.delete(phone.waterIntakes).go();
        await server.put('water_intakes', remoteWater(900, at: later));
        await sync();

        expect(await waterOf(phone), 900);
        expect(server.rowsOf('water_intakes').single['deleted_at'], isNull);
      },
    );

    test(
      'a row pointing at nothing is left out, the others are stored',
      () async {
        await server.put('supplement_intakes', {
          'supplement_id': 'gone',
          'taken_date': '2026-12-14',
          'updated_at': now.toUtc().toIso8601String(),
          'deleted_at': null,
        });
        await server.put('water_intakes', remoteWater(500, at: now));

        await sync();

        expect(await phone.select(phone.supplementIntakes).get(), isEmpty);
        expect(await waterOf(phone), 500);
      },
    );

    test('columns the app does not know are ignored', () async {
      await server.put('water_intakes', {
        ...remoteWater(500, at: now),
        'added_by_a_newer_app': 'x',
      });

      await sync();

      expect(await waterOf(phone), 500);
    });

    test('a column the app does not know keeps its value there', () async {
      await server.put('water_intakes', {
        ...remoteWater(500, at: earlier),
        'added_by_a_newer_app': 'x',
      });
      await sync();

      await setWater(phone, 700, at: now);
      await sync();

      final row = server.rowsOf('water_intakes').single;
      expect(row['drunk_ml'], 700);
      expect(row['added_by_a_newer_app'], 'x');
    });

    test('rows of a table the app does not know are passed over', () async {
      await server.put('water_intakes', remoteWater(500, at: now));
      await server.put('added_by_a_newer_app', {
        'id': 'x',
        'updated_at': now.toUtc().toIso8601String(),
        'deleted_at': null,
      });

      await sync();

      expect(await waterOf(phone), 500);
      // Counted as taken, or every exchange would bring them again.
      expect(await DriftSyncStore(phone).readPulledSeq(), 2);
      await sync();
      expect(server.asked, [0, 2]);
    });

    test('asks for what came after the latest row it took', () async {
      await sync();
      await server.put('water_intakes', remoteWater(500, at: earlier));
      await sync();
      await server.put('water_intakes', remoteWater(900, at: now));
      await sync();
      // Nothing new: asks from the same place again.
      await sync();

      expect(server.asked, [0, 0, 1, 2]);
    });

    test('tells the screens about the rows it stored', () async {
      await sync();
      final water = phone.select(phone.waterIntakes).watch();
      final seen = expectLater(
        water,
        emitsThrough(
          predicate<List<WaterIntakeRow>>((rows) => rows.length == 1),
        ),
      );

      await server.put('water_intakes', remoteWater(500, at: now));
      await sync();

      await seen;
    });
  });

  group('two devices of one account', () {
    test('what one stores, the other gets', () async {
      final (tablet, tabletEngine) = newDevice();
      await setWater(phone, 500, at: earlier);
      await addPlanWithExercise(phone);
      await sync();

      await sync(tabletEngine);
      expect(await waterOf(tablet), 500);
      final exercise = await tablet.select(tablet.planExercises).getSingle();
      expect(exercise.name, 'Suwnica');

      await setWater(tablet, 750, at: now);
      await sync(tabletEngine);
      await sync();

      expect(await waterOf(phone), 750);
    });

    test('a deletion on one reaches the other', () async {
      final (tablet, tabletEngine) = newDevice();
      await addPlanWithExercise(phone);
      await sync();
      await sync(tabletEngine);

      await phone.delete(phone.trainingPlans).go();
      await sync();
      await sync(tabletEngine);

      expect(await tablet.select(tablet.trainingPlans).get(), isEmpty);
      expect(await tablet.select(tablet.planExercises).get(), isEmpty);
    });

    test('a device with data of its own joins both sets', () async {
      final (tablet, tabletEngine) = newDevice();
      await setWater(phone, 500, at: earlier);
      await sync();

      await setWater(tablet, 300, on: DateTime(2026, 12, 13));
      await sync(tabletEngine);
      await sync();

      expect(await phone.select(phone.waterIntakes).get(), hasLength(2));
      expect(await tablet.select(tablet.waterIntakes).get(), hasLength(2));
    });
  });

  group('accounts', () {
    test(
      'another account gets every row and starts from its beginning',
      () async {
        await setWater(phone, 500, at: earlier);
        await sync();
        final other = FakeSyncRemote(phone);
        await other.put('water_intakes', {
          'intake_date': '2026-12-10',
          'drunk_ml': 200,
          'updated_at': earlier.toUtc().toIso8601String(),
          'deleted_at': null,
        });
        final otherEngine = SyncEngine(
          store: DriftSyncStore(phone),
          remote: other,
        );

        final result = await otherEngine.synchronize('other account');

        expect(result, isA<Ok<DateTime>>());
        expect(other.rowsOf('water_intakes'), hasLength(2));
        expect(await phone.select(phone.waterIntakes).get(), hasLength(2));
      },
    );

    test('remembers when the last exchange ended', () async {
      final endedAt = DateTime(2026, 12, 14, 12, 3);
      final store = DriftSyncStore(phone);
      final timed = SyncEngine(
        store: store,
        remote: server,
        now: () => endedAt,
      );

      expect(await store.readSyncedAt(), isNull);
      final result = await timed.synchronize('account');

      expect((result as Ok<DateTime>).value, endedAt);
      expect(await store.readSyncedAt(), endedAt);
    });
  });
}
