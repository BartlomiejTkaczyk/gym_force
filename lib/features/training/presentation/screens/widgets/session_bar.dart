import 'dart:ui';

import 'package:health_force_mockup/features/training/domain/entities/session_plan.dart';
import 'package:health_force_mockup/features/training/presentation/screens/widgets/session_colors.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The frosted bar at the bottom of the training screen, shown once the
/// exercise is done. A panel with a new [panelKey] rises in.
class SessionBar extends StatelessWidget {
  const SessionBar({super.key, required this.panelKey, required this.child});

  final Key panelKey;
  final Widget child;

  static const _radius = BorderRadius.all(Radius.circular(28));

  @override
  Widget build(BuildContext context) {
    final reduceMotion = MediaQuery.disableAnimationsOf(context);

    return Semantics(
      container: true,
      label: 'Przebieg ćwiczenia',
      child: DecoratedBox(
        decoration: const BoxDecoration(
          borderRadius: _radius,
          boxShadow: [
            BoxShadow(
              color: Color(0x38232864),
              offset: Offset(0, 12),
              blurRadius: 32,
              spreadRadius: -14,
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: _radius,
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 24, sigmaY: 24),
            child: DecoratedBox(
              decoration: BoxDecoration(
                color: const Color(0xD9FFFFFF),
                borderRadius: _radius,
                border: Border.all(color: const Color(0xB3FFFFFF)),
              ),
              child: Padding(
                padding: const EdgeInsets.symmetric(
                  horizontal: 16,
                  vertical: 12,
                ),
                child: AnimatedSwitcher(
                  duration: reduceMotion
                      ? Duration.zero
                      : const Duration(milliseconds: 300),
                  switchInCurve: Curves.easeOut,
                  // The panel before goes at once; only the new one moves.
                  layoutBuilder: (current, previous) =>
                      current ?? const SizedBox.shrink(),
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: AnimatedBuilder(
                      animation: animation,
                      builder: (context, child) => Transform.translate(
                        offset: Offset(0, 6 * (1 - animation.value)),
                        child: child,
                      ),
                      child: child,
                    ),
                  ),
                  child: KeyedSubtree(key: panelKey, child: child),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

/// Every set of the exercise done: on to the [next] exercise, or with none
/// left, "Zakończ trening".
class DonePanel extends StatelessWidget {
  const DonePanel({
    super.key,
    required this.next,
    required this.onNext,
    required this.onFinished,
  });

  /// Null when every exercise is finished.
  final SessionExercise? next;
  final VoidCallback onNext;
  final VoidCallback onFinished;

  @override
  Widget build(BuildContext context) {
    final next = this.next;

    return Row(
      spacing: 12,
      children: [
        const DecoratedBox(
          decoration: BoxDecoration(
            color: SessionColors.doneLight,
            shape: BoxShape.circle,
          ),
          child: SizedBox.square(
            dimension: 40,
            child: Icon(
              Icons.check_circle_outline,
              size: 22,
              color: SessionColors.doneDark,
            ),
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                next == null
                    ? 'Wszystkie ćwiczenia zrobione'
                    : 'Ćwiczenie zrobione',
                style: const TextStyle(
                  fontSize: 14,
                  height: 1.25,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
              if (next != null)
                Text(
                  'Dalej: ${next.name}',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.inkMuted,
                  ),
                ),
            ],
          ),
        ),
        if (next != null)
          _PillButton(
            label: 'Dalej',
            trailingIcon: Icons.chevron_right,
            onTap: onNext,
          )
        else
          _PillButton(label: 'Zakończ trening', onTap: onFinished),
      ],
    );
  }
}

/// The dark pill button of a panel, with an optional icon after its
/// [label].
class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.label,
    required this.onTap,
    this.trailingIcon,
  });

  final String label;
  final VoidCallback onTap;
  final IconData? trailingIcon;

  @override
  Widget build(BuildContext context) => SizedBox(
    height: 44,
    child: FilledButton(
      onPressed: onTap,
      style: FilledButton.styleFrom(
        backgroundColor: AppColors.night900,
        foregroundColor: const Color(0xFFFFFFFF),
        padding: const EdgeInsets.symmetric(horizontal: 16),
        shape: const StadiumBorder(),
        elevation: 2,
        shadowColor: const Color(0x40000000),
        textStyle: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        spacing: 6,
        children: [
          Text(label),
          if (trailingIcon case final icon?) Icon(icon, size: 18),
        ],
      ),
    ),
  );
}
