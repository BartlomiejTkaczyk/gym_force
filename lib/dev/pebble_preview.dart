import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_status.dart';
import 'package:health_force_mockup/features/home/presentation/screens/widgets/pebble/pebble_stone.dart';
import 'package:health_force_mockup/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

/// Shows every look of a Pebble on sample data.
///
/// Run with `flutter run -d chrome -t lib/dev/pebble_preview.dart`.
void main() => runApp(const _PebblePreviewApp());

const _background = Color(0xFFF6F5F1);

typedef _Sample = ({String name, IconData icon, DayAreaStatus status});

const _today = <_Sample>[
  (name: 'Sen', icon: Icons.bedtime_outlined, status: DayAreaStatus.done),
  (name: 'Jedzenie', icon: Icons.restaurant, status: DayAreaStatus.missed),
  (name: 'Trening', icon: Icons.fitness_center, status: DayAreaStatus.todo),
  (name: 'KPI', icon: Icons.speed, status: DayAreaStatus.todo),
];

const _pastDay = <_Sample>[
  (name: 'Sen', icon: Icons.bedtime_outlined, status: DayAreaStatus.done),
  (name: 'Jedzenie', icon: Icons.restaurant, status: DayAreaStatus.missed),
  (name: 'Trening', icon: Icons.fitness_center, status: DayAreaStatus.done),
  (name: 'KPI', icon: Icons.speed, status: DayAreaStatus.missed),
];

final _everyStatus = <_Sample>[
  for (final status in DayAreaStatus.values)
    (name: 'Trening', icon: Icons.fitness_center, status: status),
];

class _PebblePreviewApp extends StatelessWidget {
  const _PebblePreviewApp();

  @override
  Widget build(BuildContext context) => MaterialApp(
    title: 'Pebble',
    debugShowCheckedModeBanner: false,
    home: Scaffold(
      backgroundColor: _background,
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            // The width of a phone.
            constraints: const BoxConstraints(maxWidth: 390),
            child: const SingleChildScrollView(child: _Gallery()),
          ),
        ),
      ),
    ),
  );
}

class _Gallery extends StatelessWidget {
  const _Gallery();

  @override
  Widget build(BuildContext context) => ColoredBox(
    color: _background,
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const _Section(title: 'Twój dzień', samples: _today),
          const _Section(
            title: 'Środa, 25 listopada',
            samples: _pastDay,
            frozen: true,
          ),
          _Section(title: 'Wszystkie statusy', samples: _everyStatus),
          _Section(
            title: 'Wszystkie statusy, dzień zakończony',
            samples: _everyStatus,
            frozen: true,
          ),
          const Text(
            'Dotknij kamyka, żeby zmienić jego status.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 12, color: Color(0xFF66695F)),
          ),
        ],
      ),
    ),
  );
}

/// A titled group of Pebbles, four in a row as on Home.
class _Section extends StatelessWidget {
  const _Section({
    required this.title,
    required this.samples,
    this.frozen = false,
  });

  static const _perRow = 4;

  final String title;
  final List<_Sample> samples;
  final bool frozen;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 28),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontSize: 17,
            fontWeight: FontWeight.w600,
            color: Color(0xFF292B26),
          ),
        ),
        const SizedBox(height: 8),
        for (var start = 0; start < samples.length; start += _perRow)
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              for (var i = start; i < start + _perRow; i++)
                Expanded(
                  child: i < samples.length
                      ? _SamplePebble(sample: samples[i], frozen: frozen)
                      : const SizedBox.shrink(),
                ),
            ],
          ),
      ],
    ),
  );
}

/// A Pebble with its name and status. Tapping it moves it to the next
/// status.
class _SamplePebble extends HookWidget {
  const _SamplePebble({required this.sample, required this.frozen});

  final _Sample sample;
  final bool frozen;

  @override
  Widget build(BuildContext context) {
    final status = useState(sample.status);

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () {
        const all = DayAreaStatus.values;
        status.value = all[(status.value.index + 1) % all.length];
      },
      child: Padding(
        padding: const EdgeInsets.fromLTRB(4, 8, 4, 12),
        child: Column(
          children: [
            SizedBox.square(
              dimension: 76,
              child: Center(
                child: PebbleStone(
                  status: status.value,
                  icon: sample.icon,
                  frozen: frozen,
                ),
              ),
            ),
            const SizedBox(height: 4),
            Text(
              sample.name,
              style: const TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: Color(0xFF292B26),
              ),
            ),
            const SizedBox(height: 2),
            PebbleStatusLine(status: status.value, frozen: frozen),
          ],
        ),
      ),
    );
  }
}
