import 'package:flutter/widgets.dart';

/// The light box at the bottom of "Dzisiaj" where the step going on is
/// handled: the result of the set to do, or the rest to wait out.
class StepPanel extends StatelessWidget {
  const StepPanel({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: BoxDecoration(
      color: const Color(0xE6FFFFFF),
      borderRadius: const BorderRadius.all(Radius.circular(20)),
      border: Border.all(color: const Color(0x14292B26)),
      boxShadow: const [
        BoxShadow(
          color: Color(0x14343828),
          offset: Offset(0, 6),
          blurRadius: 16,
          spreadRadius: -8,
        ),
      ],
    ),
    child: Padding(
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 14),
      child: child,
    ),
  );
}
