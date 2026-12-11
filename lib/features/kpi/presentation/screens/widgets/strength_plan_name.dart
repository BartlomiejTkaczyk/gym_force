import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The name of a plan over its table or its exercises under the chart, e.g.
/// "Trening A", with the muscle groups of the plan after it.
class StrengthPlanName extends StatelessWidget {
  const StrengthPlanName({super.key, required this.name, this.focus});

  final String name;

  /// The muscle groups of the plan, e.g. "Nogi, plecy, klatka".
  final String? focus;

  @override
  Widget build(BuildContext context) {
    final focus = this.focus;

    return Text.rich(
      TextSpan(
        text: name,
        children: [
          if (focus != null) ...[
            const WidgetSpan(child: SizedBox(width: 6)),
            TextSpan(
              text: focus,
              style: const TextStyle(
                fontWeight: FontWeight.w400,
                color: AppColors.inkMuted,
              ),
            ),
          ],
        ],
      ),
      style: const TextStyle(
        fontSize: 12,
        height: 1.5,
        fontWeight: FontWeight.w600,
        color: AppColors.ink,
      ),
    );
  }
}
