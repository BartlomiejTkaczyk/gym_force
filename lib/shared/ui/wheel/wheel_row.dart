import 'package:gym_force/shared/ui/wheel/wheel.dart';
import 'package:material_ui/material_ui.dart';

/// Wheels side by side, sharing the band the picked values sit in.
class WheelRow extends StatelessWidget {
  const WheelRow({super.key, required this.wheels});

  /// From left to right; each takes the share of the width its
  /// [Wheel.flex] gives it.
  final List<Wheel> wheels;

  @override
  Widget build(BuildContext context) => Stack(
    alignment: Alignment.center,
    children: [
      Container(
        height: Wheel.rowHeight,
        decoration: const BoxDecoration(
          color: Color(0x0F292B26),
          borderRadius: BorderRadius.all(Radius.circular(8)),
        ),
      ),
      Row(
        children: [
          for (final wheel in wheels) Expanded(flex: wheel.flex, child: wheel),
        ],
      ),
    ],
  );
}
