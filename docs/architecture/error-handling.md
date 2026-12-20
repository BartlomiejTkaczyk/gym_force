# Obsługa błędów

## Wynik operacji

Repozytoria, porty i use case’y, których operacje mogą zawieść,
zwracają `Result<T>`:

- `Ok<T>` — sukces z wartością.
- `Err<T>` — niepowodzenie zawierające `AppError`.

Zwykłe gettery, formatowanie i czyste obliczenia nie wymagają `Result`.

Oczekiwane niepowodzenia przekazujemy jako dane. Wyjątki technologiczne
przechwytujemy na granicy infrastruktury.

## Strumienie

Metody obserwujące dane (`watch…`) zwracają zwykły `Stream<T>`.
Infrastruktura mapuje błąd strumienia na `AppError` i przekazuje go
kanałem błędów. Provider zamienia go na `AsyncError`.

## Mapowanie błędów

Implementacje repozytoriów i adapterów przechwytują wyjątki techniczne
w `try/catch`. Sukces zwracają jako `Ok`, a wyjątek mapują na `AppError`
i zwracają w `Err`.

Przechwycony `AppError` przekazujemy w `Err` bez ponownego mapowania
i logowania.

Mapper integracji rozpoznaje błędy techniczne i przypisuje im odpowiedni typ.
Dla lokalnej bazy odpowiada za to mapper błędów Drifta, umieszczony
w module bazy w `shared/`. Nierozpoznany wyjątek staje się `UnexpectedError`,
a nie domyślnie `StorageError`.

Wspólne błędy: `NetworkError`, `TimeoutError`, `UnauthorizedError`,
`StorageError`, `StorageFullError`, `ConstraintViolationError`,
`ConflictError`, `UnexpectedError`.
Błędy sieciowe zwraca mapper błędów Supabase, używany przez konto
i synchronizację. `ConflictError`
zwraca już repozytorium lokalnej bazy, gdy zapis opiera się na danych,
które zmieniły się od odczytu.

Awarie lokalnej bazy dzielimy na:

| Błąd | Kiedy |
|---|---|
| `StorageFullError` | Zabrakło miejsca na dane. |
| `ConstraintViolationError` | Dane naruszyły ograniczenie bazy, np. duplikat albo brak powiązanego rekordu. Repozytorium zamienia go na błąd domeny, gdy zna jego znaczenie. |
| `UnexpectedError` | Błąd w samym zapytaniu, np. brak tabeli. |
| `StorageError` | Pozostałe awarie bazy. |

Błędy specyficzne należą do domeny feature’a lub wspólnego modułu,
np. `ExerciseNotFoundError` do `features/training/domain/errors/`.
Dodajemy je, gdy wymagają odrębnego komunikatu lub sposobu obsługi.

## Komunikaty użytkownika

`AppError` opisuje problem i przechowuje dane diagnostyczne.
Nie zawiera tekstów UI.

Warstwa prezentacji mapuje błędy na komunikaty użytkownika.
Surowe wyjątki, szczegóły bazy i stack trace nie trafiają do UI.
Nieznany błąd otrzymuje ogólny komunikat lub tekst dobrany do operacji;
nie wyświetlamy `error.toString()`.

Walidacja domenowa zwraca błąd z kodami przypisanymi do pól.
Prezentacja zamienia kody na teksty w `presentation/mappers/`.

| Sytuacja | Zachowanie |
|---|---|
| Pierwsze pobranie danych nie powiodło się | Stan błędu + ponowienie |
| Zapis lub usunięcie nie powiodły się | Zachowanie danych i formularza + komunikat |
| Nieprawidłowe pole formularza | Błąd przy polu |
| Odświeżenie nie powiodło się | Zachowanie ostatnich danych + informacja |
| Użytkownik anulował operację | Bez komunikatu o awarii |

## Błędy na Home

Błąd jednego Area nie blokuje Home ani pozostałych Areas.
Pojęcia opisuje [structure.md](structure.md#home-area-pebble-i-tile).

| Element | Zachowanie przy błędzie |
|---|---|
| Tile | Pokazuje własny stan błędu z ponowieniem. Pozostałe Tiles działają dalej. |
| Pebble | Gdy status Area się nie wczytał, zamienia się w czarną kropkę. |

## Riverpod i UI

- Początkowy odczyt: `Err` zamieniamy na `AsyncError` w providerze.
- Akcje: ViewModel obsługuje `Result` i zachowuje dane przy błędzie.
- Wywołujący otrzymuje wynik akcji; formularz zamyka się po sukcesie.
- ViewModel nie zna `BuildContext`.
- Błędy pól przechowujemy w stanie formularza.

## Logowanie

Logujemy przez jeden wspólny logger oparty na Talkerze.

Błąd techniczny logujemy raz, w miejscu przechwycenia: typ wyjątku,
typ wynikowego błędu i stack trace, bez treści wyjątku.
Przekazanie istniejącego błędu lub pokazanie komunikatu nie loguje go ponownie.

Nie logujemy walidacji i anulowania jako awarii.
Logi nie zawierają danych zdrowotnych użytkownika, np. pomiarów,
danych o śnie i zdjęć, ani haseł i tokenów.

Obserwator Riverpoda loguje tylko typy stanów i błędów providerów, bez ich
wartości. Zapis zdjęcia loguje jego `id`, rozmiar i początek skrótu SHA-256,
nigdy sam obraz.
