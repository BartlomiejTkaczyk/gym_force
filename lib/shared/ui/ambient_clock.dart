import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// How often a motion that never ends is drawn in the browser. On a phone
/// it is drawn on every frame, whatever its pace.
enum AmbientPace {
  /// [ambientWebBeats] times a second.
  smooth(1),

  /// Half as often: for what changes too slowly to tell the difference.
  slow(2);

  const AmbientPace(this._every);

  /// Every which beat of the clock counts.
  final int _every;
}

/// How many times a second the clock beats in the browser.
const ambientWebBeats = 24;

/// The one clock of the motions that never end, such as twinkling stars, a
/// floating supplement or the waves of a Pebble.
///
/// The browser draws the whole screen again whenever anything on it
/// changes, and on every frame a ticker asks for. So there the clock runs
/// on a timer and all these motions change on the same few frames a second.
/// On a phone it beats on every frame, as a ticker of their own would.
///
/// The clock runs only while something listens to it.
final class _AmbientClock {
  late final Map<AmbientPace, _Beats> beats = {
    for (final pace in AmbientPace.values) pace: _Beats(this),
  };

  /// The seconds the clock has run for.
  double seconds = 0;

  bool _running = false;
  int _count = 0;

  // The browser's clock.
  Timer? _timer;
  final _watch = Stopwatch();

  // A phone's clock: a ticker counts from zero whenever it starts.
  Ticker? _ticker;
  double _secondsAtStart = 0;

  void _listenersChanged() {
    final heard = beats.values.any((beats) => beats.isHeard);
    if (heard == _running) return;
    _running = heard;
    if (kIsWeb) {
      if (heard) {
        _watch.start();
        _timer = Timer.periodic(
          const Duration(
            microseconds: Duration.microsecondsPerSecond ~/ ambientWebBeats,
          ),
          (_) => _beat(_watch.elapsedMicroseconds / 1e6),
        );
      } else {
        _watch.stop();
        _timer?.cancel();
        _timer = null;
      }
    } else {
      if (heard) {
        _secondsAtStart = seconds;
        _ticker = Ticker(
          (elapsed) => _beat(_secondsAtStart + elapsed.inMicroseconds / 1e6),
        )..start();
      } else {
        _ticker?.dispose();
        _ticker = null;
      }
    }
  }

  void _beat(double now) {
    seconds = now;
    _count++;
    for (final MapEntry(key: pace, value: beats) in beats.entries) {
      if (!kIsWeb || _count % pace._every == 0) beats.beat();
    }
  }
}

final _clock = _AmbientClock();

/// The beats of one [AmbientPace].
class _Beats extends ChangeNotifier {
  _Beats(this._clock);

  final _AmbientClock _clock;

  // Counted here: a listener that leaves during a beat still counts for
  // [hasListeners] until the beat is over.
  int _listeners = 0;

  bool get isHeard => _listeners > 0;

  void beat() => notifyListeners();

  @override
  void addListener(VoidCallback listener) {
    super.addListener(listener);
    _listeners++;
    _clock._listenersChanged();
  }

  @override
  void removeListener(VoidCallback listener) {
    super.removeListener(listener);
    _listeners--;
    _clock._listenersChanged();
  }
}

/// A widget's ear for the ambient clock; see [useAmbientBeat].
///
/// It works as a ticker does: it hears the clock from [start] to [stop],
/// and not while tickers are off where the widget is, e.g. under another
/// screen.
class AmbientBeat {
  AmbientBeat._(this._beats, this._onBeat);

  final _Beats _beats;
  final ValueChanged<double> _onBeat;

  bool _wanted = false;
  bool _muted = false;
  bool _listening = false;

  /// Whether it was started and not stopped since.
  bool get isActive => _wanted;

  void start() {
    _wanted = true;
    _sync();
  }

  void stop() {
    _wanted = false;
    _sync();
  }

  void _mute(bool muted) {
    _muted = muted;
    _sync();
  }

  void _sync() {
    final listen = _wanted && !_muted;
    if (listen == _listening) return;
    _listening = listen;
    if (listen) {
      _beats.addListener(_hear);
    } else {
      _beats.removeListener(_hear);
    }
  }

  void _hear() => _onBeat(_clock.seconds);
}

/// Calls [onBeat] with the seconds of the ambient clock on each of its
/// beats, once the returned [AmbientBeat] is started. The seconds only
/// ever grow, and stand still while nothing hears the clock.
AmbientBeat useAmbientBeat(
  ValueChanged<double> onBeat, {
  AmbientPace pace = AmbientPace.smooth,
}) {
  // The beat calls the newest one.
  final callback = useRef(onBeat)..value = onBeat;
  final beat = useMemoized(
    () => AmbientBeat._(_clock.beats[pace]!, (seconds) {
      callback.value(seconds);
    }),
    [pace],
  );
  useEffect(() => beat.stop, [beat]);
  beat._mute(!TickerMode.valuesOf(useContext()).enabled);
  return beat;
}

/// The seconds of the ambient clock, changing on each of its beats while
/// [running]. For painters that move all the time: they repaint without
/// building again.
ValueListenable<double> useAmbientSeconds({
  AmbientPace pace = AmbientPace.smooth,
  bool running = true,
}) {
  final seconds = useValueNotifier(_clock.seconds);
  final beat = useAmbientBeat((now) => seconds.value = now, pace: pace);
  useEffect(() {
    if (running) {
      beat.start();
    } else {
      beat.stop();
    }
    return null;
  }, [beat, running]);
  return seconds;
}

/// A value that goes from 0 to 1 again and again, once every [period],
/// while [running]; 0 otherwise. Each time it starts, it stays at 0 for
/// [delay] first, so that neighbours can move out of step.
ValueListenable<double> useAmbientLoop({
  required Duration period,
  Duration delay = Duration.zero,
  AmbientPace pace = AmbientPace.smooth,
  bool running = true,
}) {
  final value = useValueNotifier(0.0);
  // The seconds of the clock at the first beat since the start.
  final startedAt = useRef<double?>(null);
  final beat = useAmbientBeat((now) {
    final since =
        now -
        (startedAt.value ??= now) -
        delay.inMicroseconds / Duration.microsecondsPerSecond;
    value.value = since <= 0
        ? 0
        : since * Duration.microsecondsPerSecond / period.inMicroseconds % 1;
  }, pace: pace);
  useEffect(() {
    if (running) {
      startedAt.value = null;
      beat.start();
    } else {
      beat.stop();
      value.value = 0;
    }
    return null;
  }, [beat, running]);
  return value;
}
