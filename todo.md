# Fundamenty kodu — do zrobienia

Tymczasowa lista plików, które muszą istnieć, żeby pierwszy Area dało się
napisać zgodnie z `docs/architecture/`. Odhaczamy na bieżąco; po skończeniu
plik można usunąć.

Ścieżki z gwiazdką (*) to propozycja — dokumenty wskazują tam tylko folder
albo samo istnienie elementu.

## Do ustalenia przed kodem

Dokumenty nie precyzują, gdzie leżą te elementy. Po ustaleniu dopisać
do `structure.md`.

- [x] Wspólny logger (Talker) — w którym module?
  → `shared/logging/app_log.dart`, opisane w `structure.md`, „Dependency injection"

## `core/`

- [x] `core/result/result.dart` — `Result<T>`, `Ok<T>`, `Err<T>`
  (`error-handling.md`, „Wynik operacji")
- [x] `core/errors/app_error.dart` — `AppError` oraz `NetworkError`,
  `TimeoutError`, `UnauthorizedError`, `StorageError`, `StorageFullError`,
  `ConstraintViolationError`, `ConflictError`, `UnexpectedError`
  (`error-handling.md`, „Mapowanie błędów")

## `shared/`

- [x] `shared/day_areas/day_area.dart` — kontrakt `DayArea` i wspólny zestaw
  statusów `DayAreaStatus` (`structure.md`, „Kontrakt Area")
- [x] `shared/day_areas/day_areas_provider.dart` — `dayAreasProvider`
- [x] `shared/database/app_database.dart` i `app_database_provider.dart` —
  `AppDatabase` bez tabel i `appDatabaseProvider` (`structure.md`,
  „Dane lokalne" i „Dependency injection")
- [x] `web/sqlite3.wasm` i `web/drift_worker.js` — baza działa w podglądzie
  w przeglądarce (opis w `CLAUDE.md`, „Drift in the browser")
- [x] `shared/database/drift_error_mapper.dart` — `mapDriftError`, zamiana
  wyjątków bazy na `AppError` (`error-handling.md`, „Mapowanie błędów")
- [x] `shared/logging/app_log.dart` — globalna instancja Talkera `appLog`
  (`structure.md`, „Dependency injection"; `error-handling.md`, „Logowanie")
- [x] `shared/clock/today_provider.dart`* — `todayProvider`, bieżący dzień;
  zmienia się o północy i po powrocie do aplikacji
- [x] `shared/theme/app_colors.dart`* — `AppColors`, kolory aplikacji
- [x] `shared/profile/`* — profil użytkownika: encja `UserProfile`, kontrakt
  `UserProfileRepository` (`watch()`), `DriftUserProfileRepository`
  i `userProfileRepositoryProvider`
- [x] `shared/database/tables/` — pierwsza tabela `user_profiles`; schemat
  w wersji 2 (`docs/architecture/database.md`)
- [x] `shared/ui/` — `GlassCard`, `AppBackground`, `ScreenHeader`,
  elementy ekranów ustawień (`settings/`) i kamień kamyka (`pebble/`,
  używa go też przełącznik oceny nocy w Area Sen)

## `app/`

- [x] `main.dart` — wywołanie bootstrapu (`structure.md`, „Główne foldery")
- [x] `app/bootstrap.dart` — `ProviderScope`, obserwator Riverpoda, przekazanie
  listy Areas (`structure.md`, „Dependency injection" i „Rejestracja Areas").
  Bazy nie otwiera: Drift robi to przy pierwszym użyciu providera.
- [x] `app/day_areas.dart` — lista Areas w kolejności Pebbles; na razie
  przykładowe Areas z `lib/dev/sample_day_areas.dart`
- [x] `app/health_force_app.dart` — `MaterialApp` z routerem
  (`structure.md`, tabela folderów)
- [x] `app/routing/app_router.dart` i `routes.dart` — `/home` i `/home/<areaId>`
  (`structure.md`, tabela folderów)

## `features/home/`

- [x] `screens/home_screen.dart` — `HomeScreen` (`naming.md`, słownik)
  - [x] API dla routera: `selectedAreaId` i `onAreaSelected`
  - [x] zawartość: lista Areas, dzisiejsza data, wybrany dzień
  - [x] imię i inicjały z profilu — `presentation/providers/user_profile_provider.dart`
- [x] `screens/layouts/home/home_layout.dart` — kompozycja Home
  (`structure.md`, „Ekrany i layouty"): nagłówek, pasek tygodnia, Pebbles,
  Tiles wybranego Area
- [x] Widget `Pebble` — znacznik statusu Area
  (`naming.md`, słownik; `error-handling.md`, „Błędy na Home")
  - [x] wygląd sześciu statusów i lodu minionego dnia — kamień
    w `shared/ui/pebble/`, podpis w `screens/widgets/pebble/`; podgląd
    na przykładowych danych: `lib/dev/pebble_preview.dart`
  - [x] obserwuje status swojego Area; czarna kropka przy błędzie
- [ ] Czcionki z makiety (Inter Tight, Instrument Serif) — na razie domyślna

## Profil i ustawienia

Ekrany z makiety `features/06-settings`. Ustalenia:
- ustawienia trzymamy jako obecne wartości (bez historii);
- ustawienia wszystkich Areas należą do Profilu (`features/profile/`):
  ekrany i zapis w bazie; inne feature’y czytają ustawienia z tabel;
- dokładnie dwa plany treningowe: A i B;
- dni treningowe ustala się osobno na każdy tydzień, a godzinę osobno dla
  każdego dnia; nowy tydzień zaczyna od planu poprzedniego; ustawia się tylko
  bieżący tydzień; pola „planowany czas” nie ma; przerwa między seriami
  należy do ćwiczenia.

- [x] a) fundament bazy i `database.md`; profil w bazie (`lib/dev/sample_data.dart`
  zapisuje przykładowy); ekran Profilu `features/profile/`, otwierany awatarem
  na Home (`/profile`). Wiersze jeszcze niczego nie otwierają.
- [x] b) ustawienia Snu: cel snu, czas zasypiania
  (`/profile/sleep-settings`); wiersz Sen w Profilu pokazuje wartości
- [x] c) ustawienia Jedzenia: cele dzienne, woda, suplementy
  (`/profile/food-settings`, schemat w wersji 7); wiersz Jedzenie
  w Profilu pokazuje wartości
- [x] d) ustawienia Treningu: plan bieżącego tygodnia — liczba treningów,
  dni i godzina każdego dnia (`/profile/training-settings`)
- [x] e1) plany A i B: partie mięśni, ćwiczenia, serie, powtórzenia,
  przerwa, opis, film, kolejność (`/profile/plans/A`, `/profile/plans/B`);
  wiersze planów w Profilu pokazują partie i liczbę ćwiczeń
- [x] e2) zdjęcia ćwiczeń z podpisami: z galerii (`image_picker`), najwyżej
  6 na ćwiczenie, zapisane w bazie (`exercise_photos`)
- [ ] f) ustawienia KPI

## Poza listą

- Pliki poszczególnych Areas (wizytówka, provider statusu, Tiles) powstaną
  razem z każdym feature’em.
