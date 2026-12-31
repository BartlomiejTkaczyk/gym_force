import 'dart:async';

import 'package:flutter_hooks/flutter_hooks.dart';

/// The time now. While [every] is given, the widget builds again that often,
/// so the time stays up to date.
DateTime useNow(Duration? every) {
  final ticks = useState(0);
  useEffect(() {
    if (every == null) return null;
    final timer = Timer.periodic(every, (_) => ticks.value++);
    return timer.cancel;
  }, [every]);
  return DateTime.now();
}

/// A value going back and forth between 0 and 1 every [period] seconds,
/// easing in and out at both ends.
double swing(double seconds, double period, {double delay = 0}) {
  final phase = ((seconds + delay) / period) % 2;
  final linear = phase < 1 ? phase : 2 - phase;
  return linear * linear * (3 - 2 * linear);
}
