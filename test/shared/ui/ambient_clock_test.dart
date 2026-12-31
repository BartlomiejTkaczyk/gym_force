import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/ambient_clock.dart';

void main() {
  const frame = Duration(milliseconds: 100);

  testWidgets('the seconds pass only while running', (tester) async {
    late ValueListenable<double> seconds;
    Widget app({required bool running}) => HookBuilder(
      builder: (context) {
        seconds = useAmbientSeconds(running: running);
        return const SizedBox();
      },
    );

    await tester.pumpWidget(app(running: true));
    final start = seconds.value;
    await tester.pump(frame);
    await tester.pump(frame);
    expect(seconds.value, closeTo(start + 0.2, 1e-9));

    await tester.pumpWidget(app(running: false));
    final stopped = seconds.value;
    await tester.pump(frame);
    expect(seconds.value, stopped);
    // Nothing listens: the clock asks for no more frames.
    expect(SchedulerBinding.instance.transientCallbackCount, 0);

    await tester.pumpWidget(app(running: true));
    await tester.pump(frame);
    await tester.pump(frame);
    expect(seconds.value, greaterThan(stopped));
  });

  testWidgets('the clock is not heard where tickers are off', (tester) async {
    late ValueListenable<double> seconds;
    Widget app({required bool enabled}) => TickerMode(
      enabled: enabled,
      child: HookBuilder(
        builder: (context) {
          seconds = useAmbientSeconds();
          return const SizedBox();
        },
      ),
    );

    await tester.pumpWidget(app(enabled: false));
    final start = seconds.value;
    await tester.pump(frame);
    expect(seconds.value, start);
    expect(SchedulerBinding.instance.transientCallbackCount, 0);

    await tester.pumpWidget(app(enabled: true));
    await tester.pump(frame);
    await tester.pump(frame);
    expect(seconds.value, greaterThan(start));
  });

  testWidgets('a loop waits for its delay, goes round and rests at 0', (
    tester,
  ) async {
    late ValueListenable<double> loop;
    Widget app({required bool running}) => HookBuilder(
      builder: (context) {
        loop = useAmbientLoop(
          period: const Duration(seconds: 1),
          delay: const Duration(milliseconds: 300),
          running: running,
        );
        return const SizedBox();
      },
    );

    await tester.pumpWidget(app(running: true));
    // The first beat starts the count.
    await tester.pump(frame);
    await tester.pump(frame);
    await tester.pump(frame);
    expect(loop.value, 0);

    await tester.pump(const Duration(milliseconds: 500));
    expect(loop.value, closeTo(0.4, 1e-6));
    await tester.pump(const Duration(milliseconds: 800));
    expect(loop.value, closeTo(0.2, 1e-6));

    await tester.pumpWidget(app(running: false));
    expect(loop.value, 0);
    await tester.pump(frame);
    expect(loop.value, 0);
  });

  testWidgets('the clock stops when the last listener leaves', (tester) async {
    await tester.pumpWidget(
      HookBuilder(
        builder: (context) {
          useAmbientSeconds();
          return const SizedBox();
        },
      ),
    );
    await tester.pump(frame);
    expect(SchedulerBinding.instance.transientCallbackCount, 1);

    await tester.pumpWidget(const SizedBox());
    expect(SchedulerBinding.instance.transientCallbackCount, 0);
  });
}
