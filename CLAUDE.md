# CLAUDE.md

Guidance for Claude Code when working in this repository.

## What is Gym Force

A Flutter app that helps the user reach their results at the gym. It tracks
training, sleep, food and body measurements (KPI) day by day.

- Phone only. The browser build exists for previewing during development,
  so the emulator is not needed; it is not a product target. The `web/` and
  `windows/` folders stay.
- Works offline. Data is stored locally with Drift. Signed in to a Supabase
  account, it is synced to the server and the user's other devices; photos
  stay on the device for now. A build without a Supabase project works on
  the device only. See `supabase/README.md`.
- The clickable design mockup (React) is the reference for the look of the
  screens only, not for behaviour or rules. It lives outside this repository,
  at `C:\Users\LENOVO\Documents\temp\health_force_mockup`.

## Commands

- `flutter pub get` — install dependencies
- `dart run build_runner watch` — regenerate `*.g.dart` and `*.freezed.dart`
  on every change; see "Code generation" below
- `flutter analyze` — Dart, Flutter and Riverpod lints
- `flutter test` — all tests under `test/`
- `flutter gen-l10n` — regenerate `lib/shared/l10n/generated/` after an ARB
  file changes; the build_runner watcher does not do it
- `flutter run -d chrome` — preview in the browser

## Code generation

`dart run build_runner watch` is kept running in the background for the whole
working session. It regenerates the files after a change to a `@riverpod`
provider, a Freezed model, a `@JsonSerializable` class or a Drift table or
database.

- Do not run `build_runner` after each change. After editing, give the
  watcher a few seconds before running `flutter analyze` or the tests.
- If the generated files stay out of date, check whether the watcher is
  running: look for a process whose command line contains
  `build_runner watch`. Start it, once and in the background, only when it is
  not running.
- Never start a second watcher. Two of them in one project get in each
  other's way.

## Dart MCP server

A Dart MCP server named `dart` is set up for this project; its tools are named
`mcp__dart__*`. Its configuration is local to this machine and is not part of
the repository.

Use it to work with the running app: launch and stop it, hot reload and hot
restart, read its logs and runtime errors, and inspect the widget tree. If the
tools are missing, the server is not connected; ask the user to check `/mcp`.

## Architecture

Read the rules in `docs/architecture/` before adding or moving code. They
describe the target structure; the code may not have caught up with them yet.

- [structure.md](docs/architecture/structure.md) — folders, the feature
  template, layers and their allowed dependencies, Home / Area / Pebble / Tile
- [naming.md](docs/architecture/naming.md) — glossary and the names of
  classes, files, providers, methods and fields
- [error-handling.md](docs/architecture/error-handling.md) — `Result`,
  `AppError`, error mapping, user messages and logging
- [database.md](docs/architecture/database.md) — Drift tables, column
  conventions, migrations and sample data

Never change, add or delete anything in `docs/` without the user's explicit
consent, given for that change. When code makes a document out of date, say
what should change and ask first.

The app is built around the Home screen. Each Area (`sleep`, `food`,
`training`, `kpi`) is a feature that supplies the Tiles shown on Home; a
Pebble is the Area's status marker. Most features have no screen of their own.

## Conventions

- Identifiers and comments are English. UI texts live in the ARB files in
  `lib/shared/l10n/arb/`, never in code: Polish (`app_pl.arb`) is the
  template and every other `app_<language>.arb` its translation (English,
  German, Spanish, French, Portuguese and Hindi). The documents in
  `docs/architecture/` are Polish.
- Material widgets come from `package:material_ui/material_ui.dart`, never
  from `package:flutter/material.dart` or `package:flutter/cupertino.dart`.
  The two libraries define separate types (`MaterialApp`, `Theme`,
  `TabController`…) that do not mix.
- Riverpod providers are declared with codegen (`@riverpod`). Flutter Hooks
  are the default for local UI state. Complex state uses Freezed.
- Never edit generated files (`*.g.dart`, `*.freezed.dart`,
  `lib/shared/l10n/generated/`) by hand.
- `riverpod_lint` runs as an analyzer plugin configured in
  `analysis_options.yaml`, so `flutter analyze` reports its lints too.

## Drift in the browser

`web/sqlite3.wasm` and `web/drift_worker.js` let the database open in the
browser preview. Both come from the GitHub release of drift that matches the
`drift` version in `pubspec.lock` (currently `drift-2.35.4`). When upgrading
drift, replace both files from the new release.

Without extra HTTP headers the browser falls back to IndexedDB storage, which
is enough for previewing.
