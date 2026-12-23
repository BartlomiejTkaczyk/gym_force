# Baza danych

Dane zapisujemy lokalnie w SQLite przez Drift. Aplikacja ma jedną bazę,
`AppDatabase` w `shared/database/`. Kontrakty repozytoriów i zasady warstw
opisuje [structure.md](structure.md#dane-lokalne), a błędy
[error-handling.md](error-handling.md).

## Tabele

Definicje tabel leżą w `shared/database/tables/`, jeden plik na moduł,
np. `profile_tables.dart`, `sleep_tables.dart`. `AppDatabase` wymienia
wszystkie tabele, a `shared/` nie importuje feature’ów, dlatego definicje są
wspólne. Kod, który czyta i zapisuje tabelę, należy do infrastruktury
feature’a albo wspólnego modułu, który jej potrzebuje. Tę samą tabelę może
czytać kilka feature’ów, każdy własnym repozytorium.

| Element | Nazwa | Przykład |
|---|---|---|
| Plik | `<moduł>_tables.dart` | `profile_tables.dart` |
| Klasa tabeli | liczba mnoga | `UserProfiles` |
| Klasa wiersza | `@DataClassName('<Nazwa>Row')` | `UserProfileRow` |
| Mapper wiersza | rozszerzenie z `toDomain()` w `infrastructure/mappers/` | `UserProfileRowMapper` |

Klasa wiersza ma sufiks `Row`, żeby nie zderzała się z encją domeny.
Wiersze Drifta nie wychodzą poza infrastrukturę: repozytorium zwraca encje.

## Kolumny

| Dane | Zapis | Przykład |
|---|---|---|
| Element listy | `id`: tekst, UUID tworzony w aplikacji | suplement, ćwiczenie |
| Tabela z jednym wierszem | `id`: liczba, zawsze 1 (`CHECK (id = 1)`) | profil, ustawienia Snu, Jedzenia i KPI |
| Chwila w czasie | `DateTime` Drifta, sufiks `At` | `updatedAt` |
| Data kalendarzowa | tekst `RRRR-MM-DD`, sufiks `Date`, przez `CalendarDateConverter` | `weekStartDate` |
| Godzina dnia | minuty od północy, sufiks `MinuteOfDay` | 18:00 → `1080` |
| Dzień tygodnia | liczba 1–7 jak `DateTime.weekday`, poniedziałek to 1 | `weekday` |
| Zbiór dni tygodnia | maska bitów, poniedziałek to bit 0 | pn., śr., pt. → `0b10101` |
| Ułamek | liczba całkowita w mniejszej jednostce, jednostka w nazwie | 0,5 kg → `toleranceGrams = 500`, 82,7 cm → `lengthMm = 827` |
| Zamknięty zestaw wartości | nazwa wartości enuma (`textEnum`) | `'scoop'` |
| Zdjęcie | `BlobColumn`, obraz zmniejszony przy wyborze | zdjęcie ćwiczenia, zdjęcie sylwetki |
| Kolejność na liście | `position`: liczba | — |

- UUID nie zderza się z rekordami z innego urządzenia przy synchronizacji.
- Data jako tekst nie przesuwa się przy zmianie strefy czasowej.
- Ułamki jako liczby całkowite porównujemy bez błędów zaokrągleń.
- Nazwa wartości enuma nie zmienia znaczenia, gdy zmieni się kolejność
  wartości w kodzie.
- Zdjęcia w bazie działają tak samo na telefonie i w przeglądarce i znikają
  razem ze swoim wierszem. Zapytania list nie czytają kolumny z obrazem;
  obraz wczytujemy osobno, gdy jest pokazywany.

Każda tabela ma kolumnę `updatedAt`, potrzebną później synchronizacji.
Repozytorium ustawia ją przy każdym zapisie.

## Ustawienia

Ustawienia trzymamy jako obecne wartości: zmiana nadpisuje wiersz. Reguły
statusów korzystają z obecnych ustawień także dla minionych dni.

Profil (`user_profiles`) ma datę startu (`startDate`), od której użytkownik
pracuje nad sobą. Ustawia się ją na ekranie Profilu; do tego czasu kolumna
jest pusta. Znaczenie daty dla Home opisuje
[structure.md](structure.md#kontrakt-area).

Ustawienia wszystkich Areas zapisuje feature `features/setting/`. Feature,
który potrzebuje ustawienia, czyta jego tabelę własnym repozytorium.
Feature’y nie importują się nawzajem i nie przekazują sobie ustawień przez
`app/`.

Plan treningów jest ustalany na każdy tydzień osobno
(`weekly_training_schedules`, `scheduled_training_days`). Tydzień bez
wiersza przejmuje plan ostatniego wcześniej ustawionego tygodnia. Dni
treningów bieżącego tygodnia zmienia też Trening, gdy użytkownik przenosi
trening na inny dzień: zapisuje wtedy plan tego tygodnia w tych samych
tabelach.

Plany treningowe A i B (`training_plans`, `plan_exercises`) zapisujemy
w całości: ćwiczenia są aktualizowane w miejscu po `id`, a usunięte
z planu znikają z tabeli. Plan bez wiersza nie ma jeszcze partii mięśni ani
ćwiczeń. Zdjęcia ćwiczeń (`exercise_photos`, najwyżej 6 na ćwiczenie)
zapisujemy tak samo; zdjęcie podmienione na inne dostaje nowe `id`, więc raz
wczytany obraz się nie zmienia.

Start planu KPI (`planStartDate` w `kpi_settings`) jest pusty, dopóki
użytkownik go nie ustawi. Od niego liczą się tygodnie planu i terminy
podsumowań.

Wybór języka nie trafia do bazy. To ustawienie urządzenia: zapisujemy je
w `shared_preferences`, nie synchronizujemy go, a jego zmiana nie wymaga
migracji ([structure.md](structure.md#języki)).

## Wpisy dnia

To, co użytkownik zrobił danego dnia, zapisujemy z datą kalendarzową dnia.
Wzięte suplementy (`supplement_intakes`) mają jeden wiersz na suplement
i dzień: wzięcie dodaje wiersz, cofnięcie go usuwa, a suplement bez wiersza
nie był tego dnia wzięty. Usunięcie suplementu z listy usuwa też jego
wpisy.

Wypitą wodę (`water_intakes`) zapisujemy jako sumę dnia w mililitrach,
jeden wiersz na dzień; każda zmiana nadpisuje sumę. Dzień bez wiersza nie
ma wypitej wody. Cel (liczba szklanek i pojemność szklanki) pochodzi
z obecnych ustawień Jedzenia.

Zjedzone kalorie i makroskładniki (`nutrition_intakes`) zapisujemy tak samo:
jeden wiersz na dzień z sumami dnia w kcal i gramach, nadpisywanymi przy
każdej zmianie. Dzień bez wiersza nie ma nic zjedzonego. Cele pochodzą
z obecnych ustawień Jedzenia.

Los treningu (`training_logs`) ma jeden wiersz na trening, który trwa
(`active`), jest zrobiony (`done`) albo opuszczony (`missed`). Dzień
treningowy bez wiersza ma trening jeszcze w planie. Wiersz trzyma datę,
chwilę rozpoczęcia i zakończenia, wybrany plan A albo B oraz ćwiczenie
otwarte na ekranie treningu. Plan wybiera się tylko dla treningu już
rozpoczętego, czyli mającego wiersz.

Kluczem wiersza jest UUID, a nie data: trening przeniesiony na inny dzień
zachowuje swój wiersz z seriami, zmienia się tylko data. Data nie jest
unikalna, żeby dwa treningi mogły zamienić się dniami; jednego treningu na
dzień pilnuje plan tygodnia. Zapis tygodnia zmienia wiersze w miejscu i nie
rusza wybranego planu ani otwartego ćwiczenia.

Zapisane serie (`training_sets_log`) mają jeden wiersz na serię z wynikiem:
ciężar w gramach, powtórzenia, ocenę, chwilę zapisu i koniec przerwy po
serii. Zapis wyniku, oceny albo końca przerwy zmienia tylko wiersz tej
jednej serii. Trening przywrócony do planu (także odstawiony bez dnia)
traci wiersz, a z nim serie. Ćwiczenie usunięte z planu zabiera swoje serie.

„Poprzednie treningi” ćwiczenia to trzy ostatnie wcześniejsze treningi,
w których zapisano choć jedną jego serię, bez względu na los treningu.

Pomiary ciała zapisujemy z dniem pomiaru. Waga (`weight_measurements`) ma
jeden wiersz na dzień, a obwody (`circumference_measurements`) jeden wiersz
na dzień i część ciała (`waist`, `arm`, `chest`, `thigh`). Ponowny zapis
w tym samym dniu nadpisuje wartość. Zdjęcia sylwetki (`progress_photos`) mają
klucz UUID, datę dnia i kolejność w tym dniu: kolejne zdjęcia dnia dopisują
się na końcu, a usunięcie zdjęcia usuwa jego wiersz.

Noce (`nights`) mają po jednym wierszu, od „Zaczynam sen” (`markedAt`) do
„Wstaję” (`wokeAt`). Noc w toku nie ma `wokeAt`. Noc należy do dnia,
w którym użytkownik się obudził, dlatego tabela nie ma kolumny z datą: dzień
wynika z `wokeAt`. „Anuluj” usuwa wiersz, a „Jeszcze śpię” czyści `wokeAt`.
Noc w toku 20 godzin po „Zaczynam sen” uznajemy za zapomnianą i usuwamy jej
wiersz, tak jak po „Anuluj”.
Godzinę zaśnięcia wpisaną ręcznie zapisujemy w `typedAsleepAt`. Bez niej
liczymy ją od `markedAt` z czasem zasypiania z obecnych ustawień Snu; z tych
ustawień pochodzi też cel snu.

## Migracje

`AppDatabase.schemaVersion` to wersja schematu. Każda zmiana schematu
podnosi wersję i dodaje krok w `onUpgrade`, warunkowany numerem wersji
(`if (from < 3)`). Nowa baza powstaje od razu w najnowszym schemacie
(`createAll`).

Przed otwarciem bazy włączamy sprawdzanie kluczy obcych
(`PRAGMA foreign_keys = ON`).

## Synchronizacja

Serwer trzyma wiersze jako JSON i nie zna tabel, więc zmiana schematu nie
wymaga migracji w Supabase (zob. `supabase/README.md`). Przez jakiś czas
z kontem łączą się jednak różne wersje aplikacji, dlatego schemat zmieniamy
tak, żeby starsza i nowsza wersja się rozumiały:

- Kolumny i tabele tylko dodajemy.
- Nie zmieniamy nazwy kolumny ani tabeli i nie zmieniamy znaczenia
  zapisanych wartości. Zamiast tego dodajemy nową kolumnę i w migracji
  Drifta przepisujemy do niej dane.
- Nowa kolumna ma wartość domyślną: wiersze ze starszych wersji jej nie
  mają.

Wersja, która nie zna kolumny albo tabeli, pomija je. Po aktualizacji
schematu urządzenie przy następnej wymianie pobiera wszystkie wiersze
jeszcze raz i uzupełnia nowe kolumny.

## Błędy

Oba narzędzia są w `shared/database/drift_errors.dart`. Zamieniają wyjątek
na `AppError` i logują go raz.

- Jednorazowy odczyt i zapis: `runDrift(() => …)` zwraca `Ok` z wartością
  albo `Err` z `AppError`.
- Obserwowane zapytanie (`watch…`): `mapDriftErrors()` na strumieniu.

## Dane przykładowe

`lib/dev/sample_data.dart` zapisuje dane przykładowe tam, gdzie nic jeszcze
nie ma. Istniejących danych nie nadpisuje. Bootstrap wywołuje go przed
startem UI, tylko w buildzie debug (`kDebugMode`) i demo (`DEMO=true`);
wydanie startuje z tym, co zapisał użytkownik.
