# Nazewnictwo

- Identyfikatory piszemy po angielsku.
- Komentarze piszemy po angielsku.
- Teksty UI trzymamy w plikach ARB, a nie w kodzie. Wzorcem jest polski,
  pozostałe języki są jego tłumaczeniami. Zasady opisuje sekcja
  [Teksty UI](#teksty-ui).

Przykłady pokazują konwencję. Nie oznaczają, że dana klasa już istnieje.

## Słownik

W kodzie i dokumentach używamy angielskich nazw tych pojęć.
Zasady ich działania opisuje [structure.md](structure.md#home-area-pebble-i-tile).

| Pojęcie | Opis | W kodzie |
|---|---|---|
| Home | Ekran główny aplikacji. Pokazuje Pebbles wszystkich Areas i Tiles wybranego Area. | Feature `home`, ekran `HomeScreen`. |
| Area | Obszar dnia wybierany na Home, np. Sen, Jedzenie, Trening i KPI. | Kontrakt `DayArea`. Każdy Area jest feature’em: `sleep`, `food`, `training`, `kpi`. |
| Pebble | Okrągły znacznik Area na Home. Pokazuje jego status w danym dniu. | Widget `Pebble` w feature `home`. |
| Tile | Pojedynczy widget Area pokazywany na Home po wybraniu jego Pebble, np. Woda. | Widget z sufiksem `Tile`, np. `WaterTile`. |

## Feature’y i foldery

Feature nazywamy według funkcjonalności, np. `sleep`, `training`.
Foldery zbiorcze mają liczbę mnogą, np. `tiles`, `states`, `repositories`.
Folder rozbudowanego Tile ma nazwę tego Tile, np. `night_tile`.
Nazwy warstw i ich odpowiedzialności opisuje [structure.md](structure.md).

## Klasy i pliki

| Rola | Przykład klasy | Przykład pliku |
|---|---|---|
| Encja | `Exercise` | `exercise.dart` |
| Value object | `RepRange` | `rep_range.dart` |
| Kontrakt repozytorium | `ExerciseRepository` | `exercise_repository.dart` |
| Implementacja repozytorium | `DriftExerciseRepository` | `drift_exercise_repository.dart` |
| Port | `ImageProcessor` | `image_processor.dart` |
| Adapter | `JpegImageProcessor` | `jpeg_image_processor.dart` |
| Workflow | `TrainingImportWorkflow` | `training_import_workflow.dart` |
| DTO | `ExerciseDto` | `exercise_dto.dart` |
| Mapper | `ExerciseRowMapper` | `exercise_row_mapper.dart` |
| ViewModel | `TrainingSessionViewModel` | `training_session_view_model.dart` |
| Stan UI | `TrainingSessionState` | `training_session_state.dart` |
| Tile | `WaterTile` | `tiles/water_tile.dart` |
| Tile z własnym folderem | `NightTile` | `tiles/night_tile/night_tile.dart` |
| Wizytówka Area | `sleepDayArea` | `sleep_day_area.dart` |
| Ekran | `TrainingSessionScreen` | `screens/training_session_screen.dart` |
| Layout | `TrainingSessionLayout` | `screens/layouts/training_session/training_session_layout.dart` |
| Dialog | `ValuesDialog` | `values_dialog.dart` |
| Komponent UI | `WeekStrip` | `week_strip.dart` |

Nie dodajemy sufiksów `Impl`, `Entity` ani `Widget`.
Implementację wyróżnia technologia lub sposób działania.

Punkt wejścia Tile ma zawsze sufiks `Tile`. Nie nadajemy tego sufiksu
innym widgetom. Części Tile nie mają narzuconego sufiksu, np. `MoonSwitch`.

Wizytówka Area jest zmienną o nazwie `<feature>DayArea`.

`Dto` oznacza format danych na granicy integracji.
Nie używamy tego sufiksu dla stanu formularza ani modeli UI.

Mapper może być klasą, rozszerzeniem lub funkcją.
Nie tworzymy klasy wyłącznie dla zachowania nazwy z tabeli.

## Riverpod

Providery deklarujemy przez codegen. Nazwę providera tworzy generator:
do nazwy funkcji lub klasy dodaje `Provider`.

- ViewModel jest notifierem, ale w nazwie używa sufiksu `ViewModel`.
  Klasa `TrainingSessionViewModel` daje `trainingSessionViewModelProvider`.
- Funkcję providera odczytowego lub pochodnego nazywamy tak, jak
  udostępniane dane: `filteredExercises` daje `filteredExercisesProvider`.
- Provider statusu Area ma nazwę `<feature>StatusProvider`,
  np. `sleepStatusProvider`.
- Providery DI opisują zależność: `exerciseRepository` daje
  `exerciseRepositoryProvider`.
- Plik jednego providera ma sufiks `_provider.dart`; plik grupujący powiązane
  providery może mieć sufiks `_providers.dart`.

Nie dodajemy jednocześnie sufiksów `Notifier` i `ViewModel`.

## Metody

| Rodzaj operacji | Przykłady |
|---|---|
| Pobranie danych przez I/O | `fetchById`, `fetchAll` |
| Obserwowanie zmian | `watchAll`, `watchById` |
| Odczyt już dostępnej wartości | Getter lub `getCachedById` |
| Zapis | `create`, `update`, `delete` |
| Zmiana konkretnego pola | `changeStatus`, `setQuery` |
| Mapowanie | `toDomain`, `toDto`, `toFormData` |

Metoda nie powtarza bez potrzeby kontekstu klasy:
`ExerciseRepository.fetchById()` zamiast `fetchExerciseById()`.

Use case może udostępniać metodę `call()`, gdy nazwę operacji
jednoznacznie określa klasa.

## Pola i modele

- Chwile w czasie mają sufiks `At`: `createdAt`, `startedAt`.
- Data kalendarzowa ma sufiks `Date`: `measurementDate`.
- Jednostka jest jawna, jeśli nie wynika z typu:
  `weightKg`, `waterMl`, `durationMinutes`, `sizeBytes`.

Rozróżniamy role:
- `Exercise` — model domenowy.
- `ExerciseInput` — dane przekazywane do utworzenia lub aktualizacji.
- `ExerciseEditorState` — stan edytora, w tym walidacja i zapis.
- `ExerciseDto` — reprezentacja danych integracji.

Nie tworzymy osobnego modelu dla każdej roli, jeśli nie jest potrzebny.

## Teksty UI

Każdy tekst widoczny dla użytkownika, także etykieta dostępności, jest
kluczem w `shared/l10n/arb/app_pl.arb` i ma tłumaczenie w każdym
pozostałym pliku ARB.

- Klucz zaczyna się od nazwy feature’a lub modułu, a dalej opisuje miejsce
  i rolę tekstu: `sleepNightTileStartButton`, `settingProfileTitle`.
- Tekst używany w kilku feature’ach ma prefiks `common`: `commonBack`,
  `commonRemove`.
- Klucz w `app_pl.arb` ma opis (`description`): gdzie tekst się pokazuje
  i co oznaczają jego parametry.
- Liczbę mnogą zapisujemy w ARB składnią ICU (`{count, plural, …}`),
  a nie warunkami w kodzie.
- Daty i liczby formatuje `intl` z bieżącym locale, a nie z locale
  wpisanym na sztywno.
- Dane użytkownika, np. nazwy ćwiczeń i suplementów, nie są tekstami UI;
  nie tłumaczymy ich.

## Błędy

Typy błędów mają sufiks `Error`, np.:
`NetworkError`, `ExerciseNotFoundError`, `ImageProcessingError`.

Opcjonalna wspólna klasa błędów feature’a:
`TrainingError extends AppError`.

Nazwy opisują problem, a komunikaty użytkownika powstają
w warstwie prezentacji.

## Testy i pliki generowane

- Plik testowy: nazwa testowanego pliku + `_test.dart`.
- Testy trzymamy w `test/`; nie wymagamy odtwarzania całego drzewa `lib/`.
- Repozytoria testowe i dane przykładowe trafiają do `test/support/`.
- Pliki generowane zachowują nazwy wymagane przez generator,
  np. `.g.dart`, `.freezed.dart` i pliki w `shared/l10n/generated/`.
  Nie edytujemy ich ręcznie.
- Po zmianie nazwy objętej codegenem aktualizujemy odwołania
  i deklaracje `part` oraz generujemy kod ponownie.
