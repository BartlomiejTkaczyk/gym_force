# Gym Force

[![CI](https://github.com/BartlomiejTkaczyk/gym_force/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/BartlomiejTkaczyk/gym_force/actions/workflows/ci.yml)

[English](README.md) · **Polski**

Aplikacja mobilna we Flutterze, która pomaga osiągać wyniki na siłowni.
Dzień po dniu prowadzi trening, sen, jedzenie i pomiary ciała.

**[Wypróbuj w przeglądarce](https://bartlomiejtkaczyk.github.io/gym_force/)**
— wersja demo z przykładowymi danymi. To, co w niej zmienisz, zostaje tylko
w twojej przeglądarce.

- Działa na telefonie. Wersja w przeglądarce służy do podglądu podczas pracy,
  żeby nie uruchamiać emulatora.
- Działa bez internetu: dane są zapisywane lokalnie. Po zalogowaniu do konta
  Supabase trafiają na serwer i na inne urządzenia użytkownika; zdjęcia
  zostają na razie tylko na telefonie.

## Zrzuty ekranu

Ekran główny z czterema obszarami dnia:

| Jedzenie | Trening | Sen | KPI |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/home-food.png" width="200" alt="Ekran główny, obszar Jedzenie: suplementy i wypita woda"> | <img src="screenshots/home-training.png" width="200" alt="Ekran główny, obszar Trening: plan tygodnia z odważnikami"> | <img src="screenshots/home-sleep.png" width="200" alt="Ekran główny, obszar Sen: karta nocy z czasem snu"> | <img src="screenshots/home-kpi.png" width="200" alt="Ekran główny, obszar KPI: następne pomiary i obwody ciała"> |

Trening, pomiary i ustawienia:

| Trening w toku | Pełny widok KPI | Profil | Plan treningowy |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/training-session.png" width="200" alt="Trening w toku: serie, wybór ciężaru i poprzednie treningi"> | <img src="screenshots/kpi-overview.png" width="200" alt="Pełny widok KPI: wykres wagi"> | <img src="screenshots/profile.png" width="200" alt="Profil: cele, ustawienia i plany treningowe"> | <img src="screenshots/training-plan.png" width="200" alt="Plan treningowy A: lista ćwiczeń"> |

## Uruchamianie

Potrzebny jest Flutter ze stabilnego kanału z Dartem 3.13.4 lub nowszym.

```sh
flutter pub get          # tylko za pierwszym razem i po zmianie pakietów
flutter run -d chrome    # podgląd w przeglądarce
flutter run              # telefon lub emulator
```

Demo w przeglądarce to build z `--dart-define=DEMO=true`: startuje
z danymi przykładowymi, a na szerokim ekranie pokazuje aplikację w ramce
telefonu. Po każdym pushu na `main` CI publikuje je na GitHub Pages.

```sh
flutter run -d chrome --dart-define=DEMO=true
```

Wydanie demo można zbudować lokalnie poleceniem
`flutter build web --release --wasm --dart-define=DEMO=true`.
Flutter wybiera Wasm w obsługiwanych przeglądarkach, w tym w Safari od
wersji 26.2. Do porównania na tym samym telefonie dodaj `?wasm=0` przed
`#` w adresie demo, aby wymusić JavaScript i CanvasKit. Przy obu próbach
użyj tego samego dnia i obszaru po zakończeniu ładowania.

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

## Licencja

Kod jest udostępniony do wglądu. Wszelkie prawa zastrzeżone — szczegóły
w pliku [`LICENSE`](LICENSE).
