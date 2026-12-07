import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The top of a screen opened on top of another: "‹ Wróć" and a large title.
class ScreenHeader extends StatelessWidget {
  const ScreenHeader({super.key, required this.title, required this.onBack});

  final String title;
  final VoidCallback onBack;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onBack,
            // The chevron's own margin: moved left, its tip lines up with
            // the title.
            child: Transform.translate(
              offset: const Offset(-8, 0),
              child: const SizedBox(
                height: 44,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Icon(
                      Icons.chevron_left,
                      size: 28,
                      color: AppColors.brand600,
                    ),
                    Padding(
                      padding: EdgeInsets.only(right: 12),
                      child: Text(
                        'Wróć',
                        style: TextStyle(
                          fontSize: 17,
                          color: AppColors.brand600,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        Text(
          title,
          style: const TextStyle(
            fontSize: 34,
            height: 1.25,
            fontWeight: FontWeight.w700,
            letterSpacing: -0.85,
            color: AppColors.ink,
          ),
        ),
      ],
    ),
  );
}
