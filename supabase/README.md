# Supabase

Serwer dla konta i synchronizacji. Aplikacja zbudowana bez adresu projektu
działa jak dotąd, tylko na urządzeniu: w Profilu nie ma wtedy grupy „Konto”.

## Uruchomienie projektu

1. Załóż projekt w Supabase. Do pracy nad aplikacją najlepiej osobny:
   wersja debug zapisuje przy starcie dane przykładowe i po zalogowaniu
   wyśle je na konto.
2. Wykonaj migracje z `migrations/`, po kolei: wklej plik w SQL Editorze
   albo użyj `supabase link` i `supabase db push`.
3. W ustawieniach logowania otwórz szablony e-maili „Magic link or OTP”
   i „Confirm sign up” i wstaw do obu `{{ .Token }}`. Bez tego przychodzi
   link zamiast kodu, a aplikacja loguje kodem. Nowy adres dostaje szablon
   „Confirm sign up”, znany — „Magic link or OTP”.
4. Wbudowana poczta Supabase wysyła 2 wiadomości na godzinę i tylko na adresy
   osób z zespołu projektu. Dla innych adresów ustaw własny SMTP.

## Budowanie aplikacji

Adres projektu i klucz publishable (ustawienia projektu, API Keys) podaje się
przy budowaniu:

```sh
flutter run --dart-define=SUPABASE_URL=https://xxxx.supabase.co \
            --dart-define=SUPABASE_PUBLISHABLE_KEY=sb_publishable_xxxx
```

To samo dla `flutter build`, także w `codemagic.yaml`. Klucz publishable jest
jawny z założenia: dostępu do danych pilnują reguły RLS z migracji.

## Jak to działa

Źródłem prawdy jest baza na telefonie. Serwer nie zna jej tabel: trzyma
wiersze wszystkich tabel w jednej, `sync_rows`, a kolumny wiersza
w obiekcie JSON (`data`).

- Wiersz ma klucz `(user_id, table_name, row_key)`, gdzie `row_key` to
  wartości klucza lokalnego jako lista JSON, np. `["2026-12-14"]`. Wiersz
  widzi i zapisuje tylko jego właściciel.
- O wierszu decyduje nowsza zmiana (`updated_at`). Starszą serwer pomija.
- Nowszą zmianę serwer łączy z wierszem, który ma. Kolumna, której wersja
  aplikacji wysyłającej zmianę jeszcze nie zna, zachowuje wartość.
- Usunięty wiersz zostaje na serwerze z samym kluczem i `deleted_at`.
- Każda zmiana dostaje kolejny numer w ramach konta (`server_seq`).
  Urządzenie pobiera zmiany o numerach wyższych od ostatniego pobranego,
  jednym wywołaniem `sync_pull`.

## Nowa tabela albo kolumna

Serwer nie potrzebuje żadnej zmiany ani migracji.

1. Dodaj ją w Drifcie, z migracją. Nową tabelę dopisz do `syncedTables`
   w `lib/shared/database/change_tracking.dart`.
2. Trzymaj się zasad zgodności z
   [database.md](../docs/architecture/database.md#synchronizacja).

Po aktualizacji schematu urządzenie samo pobiera przy następnej wymianie
wszystkie wiersze jeszcze raz, razem z wartościami nowych kolumn zapisanymi
już przez nowszą wersję aplikacji.
