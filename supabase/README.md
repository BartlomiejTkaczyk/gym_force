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

- Każda synchronizowana tabela ma na serwerze kopię z kluczem
  `(user_id, klucz lokalny)`. Wiersz widzi i zapisuje tylko jego właściciel.
- O wierszu decyduje nowsza zmiana (`updated_at`). Starszą serwer pomija.
- Usunięty wiersz zostaje na serwerze z pustymi polami i `deleted_at`.
- Każda zmiana dostaje kolejny numer w ramach konta (`server_seq`).
  Urządzenie pobiera zmiany o numerach wyższych od ostatniego pobranego,
  jednym wywołaniem `sync_pull`.

## Nowa tabela albo kolumna

1. Dodaj ją w Drifcie; nową tabelę dopisz do `syncedTables`
   w `lib/shared/database/change_tracking.dart`.
2. Dodaj tutaj nowy plik migracji: `alter table … add column …` albo
   `create table …` z `select public.sync_track('…')`.
3. W migracji Drifta wyzeruj `pulled_seq` w `sync_states`, żeby urządzenie
   pobrało wiersze jeszcze raz, już z nowymi danymi.

Zgodności obu stron pilnuje test `test/shared/sync/server_schema_test.dart`.
