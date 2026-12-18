import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top line of a card on the training screen: an icon and a title on
/// the left, an optional [note] on the right.
class SessionCardHeader extends StatelessWidget {
  const SessionCardHeader({
    super.key,
    required this.icon,
    required this.title,
    this.note,
  });

  final IconData icon;
  final String title;
  final String? note;

  @override
  Widget build(BuildContext context) => Row(
    children: [
      Icon(icon, size: 16, color: AppColors.inkMuted),
      const SizedBox(width: 6),
      Expanded(
        child: Semantics(
          header: true,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w600,
              letterSpacing: -0.2,
              color: AppColors.ink,
            ),
          ),
        ),
      ),
      if (note case final note?)
        Expanded(
          child: Text(
            note,
            textAlign: TextAlign.end,
            style: const TextStyle(
              fontSize: 12,
              color: AppColors.inkMuted,
              fontFeatures: [FontFeature.tabularFigures()],
            ),
          ),
        ),
    ],
  );
}

/// "Teraz": marks the step going on.
class NowBadge extends StatelessWidget {
  const NowBadge({super.key});

  @override
  Widget build(BuildContext context) => Container(
    padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 1),
    decoration: const BoxDecoration(
      color: AppColors.brand600,
      borderRadius: BorderRadius.all(Radius.circular(99)),
    ),
    child: Text(
      context.l10n.trainingSessionNow,
      style: const TextStyle(
        fontSize: 10.5,
        height: 1.3,
        fontWeight: FontWeight.w600,
        color: Color(0xFFFFFFFF),
      ),
    ),
  );
}
