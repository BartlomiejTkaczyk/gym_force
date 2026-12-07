# Health Force

Aplikacja mobilna we Flutterze, która pomaga osiągać wyniki na siłowni.
Dzień po dniu prowadzi trening, sen, jedzenie i pomiary ciała.

- Działa na telefonie. Wersja w przeglądarce służy do podglądu podczas pracy,
  żeby nie uruchamiać emulatora.
- Działa bez internetu: dane są zapisywane lokalnie. Synchronizacja i kopia
  zapasowa w Supabase są planowane na później.

## Uruchamianie

Potrzebny jest Flutter ze stabilnego kanału z Dartem 3.13.4 lub nowszym.

```sh
flutter pub get          # tylko za pierwszym razem i po zmianie pakietów
flutter run -d chrome    # podgląd w przeglądarce
flutter run              # telefon lub emulator
```

## Praca nad kodem

```sh
dart run build_runner watch   # generowanie kodu, działa w tle
flutter analyze               # analiza i linty
flutter test                  # testy
```

`build_runner watch` uruchamiamy raz, w osobnym terminalu, i zostawiamy
na czas pracy. Sam generuje kod ponownie po zmianie providera `@riverpod`,
modelu Freezed, klasy `@JsonSerializable` albo tabeli lub bazy Drifta.
Plików `*.g.dart` i `*.freezed.dart` nie edytujemy ręcznie.

## Architektura

Zasady są w [`docs/architecture/`](docs/architecture/):

- [`structure.md`](docs/architecture/structure.md) — foldery, szablon
  feature’a, warstwy i ich zależności oraz Home, Area, Pebble i Tile.
- [`naming.md`](docs/architecture/naming.md) — słownik pojęć oraz nazwy klas,
  plików, providerów, metod i pól.
- [`error-handling.md`](docs/architecture/error-handling.md) — `Result`,
  `AppError`, mapowanie błędów, komunikaty i logowanie.
- [`database.md`](docs/architecture/database.md) — tabele Drifta, zapis
  kolumn, migracje i dane przykładowe.

## Technologie

| Obszar | Pakiety |
|---|---|
| Komponenty Material | material_ui |
| Stan | Riverpod z codegenem, Flutter Hooks |
| Nawigacja | go_router |
| Modele | Freezed, json_serializable |
| Dane lokalne | Drift |
| Logi | Talker |
| Wykresy i elementy UI | fl_chart, shimmer, loading_animation_widget |
| Testy | flutter_test, mocktail, fake_async |
