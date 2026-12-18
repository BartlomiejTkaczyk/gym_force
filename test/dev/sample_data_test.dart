import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/dev/sample_data.dart';
import 'package:gym_force/shared/database/app_database.dart';

void main() {
  late AppDatabase database;

  setUp(() => database = AppDatabase(NativeDatabase.memory()));
  tearDown(() => database.close());

  /// How many rows each table of Jedzenie holds.
  Future<List<int>> foodRows() async => [
    (await database.select(database.supplements).get()).length,
    (await database.select(database.supplementIntakes).get()).length,
    (await database.select(database.waterIntakes).get()).length,
    (await database.select(database.nutritionIntakes).get()).length,
  ];

  test('fills Jedzenie from a week ago up to today', () async {
    await writeSampleData(database);

    final now = DateTime.now();
    final today = DateTime(now.year, now.month, now.day);
    final days = [
      for (var daysAgo = 7; daysAgo >= 0; daysAgo--)
        DateTime(today.year, today.month, today.day - daysAgo),
    ];
    final water = await database.select(database.waterIntakes).get();
    final nutrition = await database.select(database.nutritionIntakes).get();

    expect(await database.select(database.supplements).get(), hasLength(4));
    expect(await database.select(database.supplementIntakes).get(), isNotEmpty);
    expect(water.map((row) => row.intakeDate), unorderedEquals(days));
    expect(nutrition.map((row) => row.intakeDate), unorderedEquals(days));
  });

  test('a second run changes nothing', () async {
    await writeSampleData(database);
    final before = await foodRows();

    await writeSampleData(database);

    expect(await foodRows(), before);
  });

  test("keeps the user's own supplements and marks none taken", () async {
    await database
        .into(database.supplements)
        .insert(
          SupplementsCompanion.insert(
            id: 'own',
            name: 'Cynk',
            dose: '1 tabletka',
            shape: 'tablet',
            color: 'green',
            position: 0,
          ),
        );

    await writeSampleData(database);

    final supplements = await database.select(database.supplements).get();
    expect(supplements.map((row) => row.id), ['own']);
    expect(await database.select(database.supplementIntakes).get(), isEmpty);
  });
}
