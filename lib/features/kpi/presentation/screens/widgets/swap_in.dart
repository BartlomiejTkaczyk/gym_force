import 'package:material_ui/material_ui.dart';

/// What a card shows after a switch (table or chart, veil or photos): it
/// fades in, rising a little. Give it a key that changes with the switch.
class SwapIn extends StatelessWidget {
  const SwapIn({super.key, required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context) => TweenAnimationBuilder<double>(
    tween: Tween(begin: 0, end: 1),
    duration: MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : const Duration(milliseconds: 320),
    curve: Curves.easeOut,
    builder: (context, shown, child) => Opacity(
      opacity: shown,
      child: Transform.translate(
        offset: Offset(0, 6 * (1 - shown)),
        child: child,
      ),
    ),
    child: child,
  );
}
