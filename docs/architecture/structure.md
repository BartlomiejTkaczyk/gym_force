# Struktura

Projekt organizujemy według funkcjonalności (feature-first).
Wewnątrz feature’a rozdzielamy domenę, procesy, integracje i prezentację.

Centrum aplikacji jest ekran Home. Użytkownik wybiera na nim Area, czyli
obszar dnia, np. Sen albo Trening. Każdy Area jest osobnym feature’em
i dostarcza na Home swoje Tiles: widgety pokazywane po jego wybraniu.
Większość feature’ów nie ma własnego ekranu. Zasady opisuje sekcja
[Home: Area, Pebble i Tile](#home-area-pebble-i-tile).

## Główne foldery

```text
lib/
├── main.dart       # Punkt wejścia; uruchamia bootstrap.
├── app/            # Składanie i uruchamianie aplikacji.
├── core/           # Małe fundamenty niezależne od Fluttera i feature’ów.
├── shared/         # Współdzielone moduły domenowe, techniczne i UI.
├── features/       # Funkcjonalności biznesowe.
└── dev/            # Narzędzia developerskie i dane demonstracyjne.
```

| Folder | Zawartość |
|---|---|
| `app/` | Bootstrap, konfiguracja, routing, główny widget, układ aplikacji i lista Areas. |
| `core/` | `Result`, bazowe błędy i niezależne narzędzia; bez Fluttera, Riverpoda i SDK integracji. |
| `shared/` | Wspólne moduły domenowe, integracje i UI, w tym kontrakt Area. Każdy moduł ma określoną odpowiedzialność. |
| `features/` | Kod należący do konkretnych funkcjonalności: Home, poszczególne Areas i pozostałe feature’y. |
| `dev/` | Dane przykładowe, ich reset i narzędzia developerskie; podłączane jawnie w konfiguracji aplikacji. |

Kod pozostaje przy feature, dopóki nie ma rzeczywistej potrzeby
współdzielenia. `shared/` nie jest miejscem na przypadkowe helpery.
Wspólny moduł domenowy może mieć własne `domain/`, `infrastructure/` i `di/`.
Dodajemy tylko potrzebne warstwy. Feature’y korzystają z jego encji, kontraktów
i providerów; specyficzne procesy i prezentacja zostają przy feature’ach.
Wspólne repozytorium rozszerzamy o wspólne operacje, a procesy feature’a
składamy przez jego kontrakt, bez dziedziczenia po adapterze.
`core/` pozostaje niezależny od domen biznesowych.

## Ogólny szablon feature’a

```text
features/<feature>/
├── <feature>_day_area.dart  # TYLKO AREA — wizytówka dla Home.
├── domain/                  # Modele, reguły biznesowe i kontrakty.
├── application/             # OPCJONALNE — use case’y i orkiestracja procesów.
├── infrastructure/          # Implementacje repozytoriów i integracji.
├── presentation/            # Tiles, ekrany i zarządzanie ich stanem.
└── di/                      # Składanie zależności feature’a.
```

`application/` dodajemy, gdy potrzebna jest logika procesu lub
koordynacja operacji. Proste akcje mogą wywoływać repozytorium
bezpośrednio z ViewModelu.

## Szczegółowy szablon feature’a

Podfoldery warstw dobieramy do wymagań i rozmiaru feature’a.
Area pokazuje się na Home przez `tiles/`. Folderu `screens/` potrzebuje
tylko feature z własnym ekranem; obowiązuje wtedy opisany niżej podział.

```text
features/<feature>/
├── <feature>_day_area.dart  # TYLKO AREA — wizytówka dla Home.
├── domain/
│   ├── entities/          # Modele domenowe.
│   ├── value_objects/     # Wartości z własnymi regułami.
│   ├── enums/             # Zamknięte zestawy wartości domenowych.
│   ├── repositories/      # Kontrakty dostępu do danych.
│   ├── ports/             # Kontrakty operacji zewnętrznych.
│   └── errors/            # Błędy specyficzne dla feature’a.
├── application/           # OPCJONALNE.
│   ├── use_cases/         # Operacje aplikacyjne.
│   ├── workflows/         # Rozbudowane procesy wieloetapowe.
│   └── models/            # Dane wejściowe, wyniki i postęp procesów.
├── infrastructure/
│   ├── repositories/      # Implementacje repozytoriów.
│   ├── adapters/          # Implementacje portów.
│   ├── dto/               # Modele formatów zewnętrznych.
│   └── mappers/           # Mapowanie danych zewnętrznych i domeny.
├── presentation/
│   ├── tiles/             # TYLKO AREA — Tiles pokazywane na Home.
│   ├── screens/           # OPCJONALNE — własne ekrany feature’a.
│   │   ├── layouts/       # Kompozycje ekranów i rozbudowanych dialogów.
│   │   └── widgets/       # Dialogi i mniejsze komponenty layoutów.
│   ├── view_models/       # Notifiery zarządzające stanem i akcjami UI.
│   ├── providers/         # Dane odczytowe i pochodne dla UI.
│   └── states/            # Niemutowalne modele stanu UI.
└── di/                    # Providery składające zależności.
```

## Prezentacja
- Tile i ekran są punktami wejścia prezentacji: odczytują stan
  i podłączają akcje.
- Widget renderuje dane i przekazuje akcje do ViewModelu.
  Obsługuje układ, animacje i nawigację.
- ViewModel jest notifierem Riverpoda deklarowanym przez `@riverpod`.
  Zarządza stanem i obsługuje akcje użytkownika. Nie zna `BuildContext`.
- `providers/` zawiera odczyty i obliczenia na potrzeby UI,
  np. filtrowanie, sortowanie i liczniki.
- State opisuje dane UI. Nie wykonuje operacji na repozytoriach.
  Złożony stan opisujemy modelem Freezed.
- Lokalny stan UI, np. kontrolery pól i animacje, domyślnie obsługują
  Flutter Hooks.

Osobny ViewModel i State nie są wymagane dla każdego widgetu.
Prosty stan może być reprezentowany przez bool, enum lub listę.

Dodatkowe foldery, np. `mappers/` i `formatters/`, dodajemy
w razie potrzeby. Nie kopiujemy modeli domenowych wyłącznie
dla zachowania podziału na warstwy.

## Ekrany i layouty

Własny ekran ma tylko część feature’ów, np. sesja treningowa.
Area pokazuje się na Home przez Tiles, które opisuje
[następna sekcja](#home-area-pebble-i-tile).

Wszystko, co dotyczy ekranów, leży w `presentation/screens/`: pliki ekranów
bezpośrednio w tym folderze, a ich kompozycje i komponenty w podfolderach
`layouts/` i `widgets/`.

Aplikacja jest przeznaczona na telefon. Nie ma wariantów tabletowych ani
desktopowych, więc każdy ekran ma jedną kompozycję
w `screens/layouts/<nazwa_ekranu>/`.

- Plik ekranu odczytuje stan, podłącza akcje i przekazuje je layoutowi.
- `layouts/` układa elementy ekranu; otrzymuje dane i callbacki.
  Nie odczytuje providerów ani nie wywołuje repozytoriów.
- `widgets/` zawiera komponenty używane przez layouty. Tiles z nich
  nie korzystają; części Tile leżą przy nim.

Ekran może pokazywać Tiles własnego feature’a. Layout wstawia Tile,
a ten sam odczytuje swój stan.

Kompozycja trafia do jednego pliku, np.
`screens/layouts/profile/profile_layout.dart`, używanego przez
`screens/profile_screen.dart`.

Rozbudowane dialogi ekranów stosują ten sam podział: plik w `widgets/`
obsługuje dialog i podłącza stan, a kompozycja znajduje się
w `layouts/<nazwa_dialogu>/`. Wspólne fragmenty UI pozostają w `widgets/`.

## Home: Area, Pebble i Tile

- **Home** — ekran główny aplikacji. Pokazuje Pebbles wszystkich Areas
  i Tiles wybranego Area.
- **Area** — obszar dnia wybierany na Home, np. Sen, Jedzenie, Trening
  i KPI. Każdy Area jest osobnym feature’em.
- **Pebble** — okrągły znacznik Area na Home. Pokazuje jego status
  w danym dniu.
- **Tile** — pojedynczy widget Area pokazywany na Home po wybraniu jego
  Pebble, np. Woda albo Suplementy w Area Jedzenie. Area może mieć kilka Tiles.

Większość Areas nie ma własnego ekranu, tylko Tiles. Home jest gospodarzem:
rysuje Pebbles i układa Tiles wybranego Area, ale nie zna ich zawartości.

| Element | Odpowiedzialność |
|---|---|
| Area, np. `features/sleep/` | Dane, reguła statusu dnia, Tiles, ich liczba i kolejność oraz własne ekrany, jeśli je ma. |
| Ustawienia, `features/setting/` | Ekran Profilu i ustawienia wszystkich Areas: ekrany ustawień i ich zapis w bazie. Dane profilu użytkownika są w `shared/profile/`. |
| Home, `features/home/` | Rama ekranu: nagłówek, pasek tygodnia, Pebbles i miejsce na Tiles wybranego Area. |
| Kontrakt, `shared/day_areas/` | `DayArea`, wspólny zestaw statusów i provider listy Areas. |
| `app/` | Lista Areas i ich kolejność. |

### Kontrakt Area

`DayArea` opisuje to, co Home musi wiedzieć o Area:

- identyfikator, nazwę i ikonę;
- status Area w danym dniu, udostępniany jako provider;
- opcjonalną funkcję, która zwraca listę Tiles w kolejności wyświetlania.

O tym, które Tiles pokazać i w jakiej kolejności, decyduje Area. Lista może
zależeć od jego stanu, np. od ustawień. Home jej nie filtruje ani nie
przestawia.

Ustawienia Area zapisuje `features/setting/`. Area go nie importuje: czyta
swoje ustawienia z bazy, własnym repozytorium
([database.md](database.md#ustawienia)).

Jeden Area jest zawsze wybrany, domyślnie pierwszy. Home układa jego Tiles
jeden pod drugim, pod nazwą i statusem Area; Pebbles są w pasku na dole
ekranu. Otrzymuje listę `Widget`, więc nie importuje prezentacji Area. Area
bez tej funkcji ma tylko Pebble.

Pebble obserwuje provider statusu. Akcja w Tile zapisuje dane przez
ViewModel Area, a status przelicza się sam. Tile nie przekazuje zmian
do Home przez callback.

Dzień sprzed daty startu z profilu (`shared/profile/`) nie jest oceniany.
Pebbles tego dnia mają status „nic do zrobienia”, a Home nie pyta Areas
o ich status. Bez daty startu oceniany jest każdy dzień.

Regułę statusu trzymamy w domenie Area, a jej provider
w `presentation/providers/`.

### Wizytówka Area

Area wystawia swój `DayArea` w pliku `<feature>_day_area.dart`
w katalogu głównym feature’a, np. `features/sleep/sleep_day_area.dart`.
To punkt styku Area z Home, a nie element jego prezentacji. W tym pliku
widać też, z jakich Tiles składa się Area i w jakiej kolejności.
W katalogu głównym feature’a nie umieszczamy innych plików.

### Tiles

Tiles leżą w `presentation/tiles/`. Prosty Tile to jeden plik. Rozbudowany
Tile ma własny folder o tej samej nazwie, a w nim plik `<nazwa_tile>.dart`,
który jest jego punktem wejścia.

```text
presentation/tiles/
├── water_tile.dart              # Prosty Tile: jeden plik.
└── night_tile/                  # Rozbudowany Tile: własny folder.
    ├── night_tile.dart          # Punkt wejścia.
    ├── moon_switch.dart         # Widget tego Tile.
    └── sunrise_animation.dart   # Animacja tego Tile.
```

Pozostałe pliki w folderze to części tego Tile, np. jego widgety i elementy
animacji. O tym, czy Tile dostaje folder, decyduje jego złożoność.

Część wspólna dla kilku Tiles jednego feature’a trafia
do `presentation/tiles/common/`. Folder dodajemy dopiero wtedy,
gdy taka część się pojawi.

Punkt wejścia Tile, podobnie jak ekran, odczytuje stan i podłącza akcje.
Jego części otrzymują dane i callbacki.

### Rejestracja Areas

`app/` przekazuje listę Areas do providera z `shared/day_areas/`
i ustala ich kolejność. Home pokazuje wszystkie Areas z tej listy.

Nowy Area to nowy feature z wizytówką i jeden wpis na liście w `app/`.
Home pozostaje bez zmian.

## Procesy i integracje

Use case powstaje, gdy wnosi własną logikę procesu,
koordynuje operacje lub jest wykorzystywany w kilku miejscach.
Nie tworzymy klas wyłącznie przekazujących wywołanie do repozytorium.

Rozbudowany proces może trafić do `workflows/`.
Jego kroki trzymamy przy nim, np. `workflows/import_items/steps/`.

Kontrakty operacji zewnętrznych znajdują się w `domain/ports/`,
a kontrakty dostępu do danych w `domain/repositories/`.
Nie używają typów Fluttera ani SDK integracji.

## Dane lokalne

Źródłem prawdy są dane zapisane lokalnie; aplikacja działa bez internetu.
Feature korzysta z kontraktu repozytorium w `domain/repositories/`
i nie zna sposobu zapisu. Synchronizacja z kontem Supabase działa obok,
w `shared/sync/`: wyzwalacze SQLite zapisują zmiany w kolejce, a silnik
wymienia je z serwerem. Repozytoria feature’ów o niej nie wiedzą.
Tabele, zapis kolumn i migracje opisuje [database.md](database.md).

## Dependency injection

Zależności obsługuje Riverpod. Providery deklarujemy przez codegen (`@riverpod`).
- Providery repozytoriów, adapterów i use case’ów należą do `di/`
  danego feature’a lub wspólnego modułu domenowego.
- Providery wspólnych zasobów znajdują się przy ich module,
  np. `shared/database/` lub `shared/preferences/`.
- Bootstrap inicjalizuje zasoby i konfiguruje `ProviderScope`,
  jeśli wymagają przygotowania przed uruchomieniem UI.
- Wspólny logger jest globalną instancją Talkera `appLog`
  w `shared/logging/app_log.dart`, a nie providerem: korzysta z niego bootstrap
  przed utworzeniem `ProviderScope` oraz infrastruktura, która nie ma `Ref`.
  Obserwatory Riverpoda i tras podłącza do niego `app/`.

## Języki

Teksty UI i wybór języka należą do wspólnego modułu `shared/l10n/`.
Zasady kluczy opisuje [naming.md](naming.md#teksty-ui).

```text
shared/l10n/
├── arb/             # Teksty UI: app_pl.arb (wzorzec) i jego tłumaczenia,
│                    # po jednym pliku app_<język>.arb.
├── generated/       # AppLocalizations z `flutter gen-l10n`.
├── domain/          # Wybór języka i kontrakt jego zapisu.
├── infrastructure/  # Zapis wyboru w shared_preferences.
└── di/              # Providery zapisu, locale i tekstów.
```

- Aplikacja ma jeden bieżący locale. Wynika z wyboru użytkownika, a przy
  „Języku systemu” z języka telefonu. Język, którego aplikacja nie
  obsługuje, daje angielski.
- Z bieżącego locale korzystają `MaterialApp`, formatowanie dat i liczb
  oraz kod bez `BuildContext`.
- Widget czyta teksty przez `context.l10n`. Provider bez `BuildContext`,
  np. alarm końca przerwy, czyta je z `appLocalizationsProvider`.
- Formattery dostają locale albo gotowe teksty w parametrach.
- Domena i infrastruktura nie zawierają tekstów UI. Port, który pokazuje
  tekst poza aplikacją, np. w powiadomieniu, dostaje go w parametrach.
- Wybór języka zmienia ekran Profilu (`features/setting/`) przez kontrakt
  modułu `shared/l10n/`.

## Zależności między warstwami

| Warstwa | Dozwolone zależności |
|---|---|
| `domain` | Dart, niezależne biblioteki i czyste fundamenty z `core`. |
| `application` | Domena, `core` i jawne, niezależne od technologii kontrakty potrzebnych modułów. |
| `infrastructure` | Domena, modele procesów, `core`, infrastruktura współdzielona i SDK integracji. |
| `presentation` | Domena, application, DI, publiczne elementy shared, Flutter i Riverpod. |
| `di` | Warstwy składanej funkcjonalności i providery wspólnych zależności. |

- Feature nie importuje wewnętrznej prezentacji, infrastruktury
  ani DI innego feature’a.
- Współpraca między feature’ami odbywa się przez jawne kontrakty;
  połączenie realizujemy na poziomie `app/`.
- Wizytówka Area może importować prezentację własnego feature’a.
  Nic wewnątrz feature’a jej nie importuje; korzysta z niej tylko `app/`.
- `core/` i `shared/` nie importują `app/` ani feature’ów.
- Kod produkcyjny nie zależy od `dev/` poza jawnym podłączeniem
  narzędzi developerskich w `app/`.

## Rozrost struktury
W większej prezentacji można grupować pliki według części funkcjonalności,
np. `overview/`, `editor/`, `details/`. Każda część trzyma blisko siebie
widgety, ViewModele, providery i stany.

Podział na osobne feature’y wynika z odpowiedzialności biznesowych,
nie z liczby ekranów.
