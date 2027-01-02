# Gym Force

[![CI](https://github.com/BartlomiejTkaczyk/gym_force/actions/workflows/ci.yml/badge.svg?branch=main)](https://github.com/BartlomiejTkaczyk/gym_force/actions/workflows/ci.yml)

**English** · [Polski](README.pl.md)

A Flutter mobile app that helps you get results at the gym.
Day by day, it guides your training, sleep, food and body measurements.

**[Try it in your browser](https://bartlomiejtkaczyk.github.io/gym_force/?lang=en)**
— a demo with sample data. Anything you change there stays in your browser
only.

- Built for phones. The browser version is for previewing during development,
  without starting an emulator.
- Works offline: data is stored locally. After you sign in to a Supabase
  account, it is sent to the server and to your other devices; photos stay
  on the phone for now.

## Screenshots

The screenshots show the Polish interface. The app is also available in
English, German, Spanish, French, Portuguese and Hindi.

The Home screen with the four areas of the day:

| Food | Training | Sleep | KPI |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/home-food.png" width="200" alt="Home screen, Food area: supplements and water drunk"> | <img src="screenshots/home-training.png" width="200" alt="Home screen, Training area: the week plan with kettlebells"> | <img src="screenshots/home-sleep.png" width="200" alt="Home screen, Sleep area: the night card with sleep time"> | <img src="screenshots/home-kpi.png" width="200" alt="Home screen, KPI area: next measurements and body circumferences"> |

Training, measurements and settings:

| Training in progress | Full KPI view | Profile | Training plan |
|:---:|:---:|:---:|:---:|
| <img src="screenshots/training-session.png" width="200" alt="Training in progress: sets, weight picker and previous trainings"> | <img src="screenshots/kpi-overview.png" width="200" alt="Full KPI view: weight chart"> | <img src="screenshots/profile.png" width="200" alt="Profile: goals, settings and training plans"> | <img src="screenshots/training-plan.png" width="200" alt="Training plan A: list of exercises"> |

## Running

You need Flutter from the stable channel with Dart 3.13.4 or newer.

```sh
flutter pub get          # only the first time and after changing packages
flutter run -d chrome    # preview in the browser
flutter run              # phone or emulator
```

The browser demo is a build with `--dart-define=DEMO=true`: it starts with
sample data and, on a wide screen, shows the app in a phone frame. After
every push to `main`, CI publishes it to GitHub Pages.

```sh
flutter run -d chrome --dart-define=DEMO=true
```

A release build of the demo can be made locally with
`flutter build web --release --wasm --dart-define=DEMO=true`.
Flutter picks Wasm in supported browsers, including Safari from version
26.2. To compare on the same phone, add `?wasm=0` before `#` in the demo
address to force JavaScript and CanvasKit. For both runs, use the same day
and area once loading has finished.

## Working on the code

```sh
dart run build_runner watch   # code generation, runs in the background
flutter analyze               # analysis and lints
flutter test                  # tests
```

Start `build_runner watch` once, in a separate terminal, and leave it
running while you work. It regenerates the code after a change to a
`@riverpod` provider, a Freezed model, a `@JsonSerializable` class or
a Drift table or database. Do not edit `*.g.dart` and `*.freezed.dart`
files by hand.

## Architecture

The rules are in [`docs/architecture/`](docs/architecture/) (in Polish):

- [`structure.md`](docs/architecture/structure.md) — folders, the feature
  template, layers and their dependencies, plus Home, Area, Pebble and Tile.
- [`naming.md`](docs/architecture/naming.md) — the glossary and the names of
  classes, files, providers, methods and fields.
- [`error-handling.md`](docs/architecture/error-handling.md) — `Result`,
  `AppError`, error mapping, messages and logging.
- [`database.md`](docs/architecture/database.md) — Drift tables, how columns
  are stored, migrations and sample data.

## Tech stack

| Area | Packages |
|---|---|
| Material components | material_ui |
| State | Riverpod with code generation, Flutter Hooks |
| Navigation | go_router |
| Models | Freezed, json_serializable |
| Local data | Drift |
| Logs | Talker |
| Charts and UI elements | fl_chart, shimmer, loading_animation_widget |
| Tests | flutter_test, mocktail, fake_async |

## License

The code is published for viewing only. All rights reserved — see the
[`LICENSE`](LICENSE) file.
