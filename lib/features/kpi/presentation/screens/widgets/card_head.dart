import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The heading of a card on the full view of KPI: its icon on a tile, the
/// title and a line under it.
class CardHead extends StatelessWidget {
  const CardHead({
    super.key,
    required this.icon,
    required this.title,
    this.note,
    this.sage = false,
  });

  final IconData icon;
  final String title;
  final String? note;

  /// Whether the icon's tile is sage, not apricot.
  final bool sage;

  @override
  Widget build(BuildContext context) {
    final note = this.note;

    return Row(
      spacing: 12,
      children: [
        Container(
          width: 38,
          height: 38,
          decoration: BoxDecoration(
            color: sage ? AppColors.sageLight : AppColors.brand100,
            borderRadius: const BorderRadius.all(Radius.circular(13)),
            border: Border.all(color: const Color(0x12292B26)),
            boxShadow: const [
              BoxShadow(
                color: Color(0x66343828),
                offset: Offset(0, 6),
                blurRadius: 12,
                spreadRadius: -8,
              ),
            ],
          ),
          child: Icon(
            icon,
            size: 18,
            color: sage ? AppColors.sageInk : AppColors.brand700,
          ),
        ),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            spacing: 2,
            children: [
              Semantics(
                header: true,
                child: Text(
                  title,
                  style: const TextStyle(
                    fontSize: 17,
                    height: 1.2,
                    fontWeight: FontWeight.w600,
                    letterSpacing: -0.25,
                    color: AppColors.ink,
                  ),
                ),
              ),
              if (note != null)
                Text(
                  note,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.3,
                    color: AppColors.inkMuted,
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

/// The line a card shows while it has nothing to draw.
class CardEmptyNote extends StatelessWidget {
  const CardEmptyNote(this.text, {super.key});

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 12),
    child: Text(
      text,
      style: const TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
    ),
  );
}
