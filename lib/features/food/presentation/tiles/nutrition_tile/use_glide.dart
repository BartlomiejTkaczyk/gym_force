import 'package:flutter/animation.dart';
import 'package:flutter_hooks/flutter_hooks.dart';

/// A number that glides to [target] over [duration] along [curve] each time
/// [target] changes; with [instant] it goes there at once (e.g. while a
/// finger drags it).
double useGlide(
  double target, {
  Duration duration = const Duration(milliseconds: 500),
  Curve curve = Curves.easeOut,
  bool instant = false,
}) {
  final controller = useAnimationController(
    duration: duration,
    initialValue: 1,
  );
  final from = useRef(target);
  final to = useRef(target);
  useAnimation(controller);
  double now() =>
      from.value + (to.value - from.value) * curve.transform(controller.value);

  useEffect(() {
    if (to.value == target) return null;
    if (instant) {
      from.value = target;
      to.value = target;
      controller.value = 1;
    } else {
      from.value = now();
      to.value = target;
      controller.forward(from: 0);
    }
    return null;
  }, [target]);

  return instant ? target : now();
}
