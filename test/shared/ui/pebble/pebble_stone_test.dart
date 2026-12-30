import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/shared/ui/pebble/pebble_stone.dart';

void main() {
  for (final hz in [30, 60, 90, 120]) {
    test('web ambient motion updates 24 times per second at $hz Hz', () {
      var updates = 0;
      var last = Duration.zero;
      for (var tick = 1; tick <= hz; tick++) {
        final t = Duration(microseconds: tick * 1000000 ~/ hz);
        if (webPebbleFrame(t) == webPebbleFrame(last)) continue;
        last = t;
        updates++;
      }
      expect(updates, 24);
      expect(last, const Duration(seconds: 1));
    });
  }
}
