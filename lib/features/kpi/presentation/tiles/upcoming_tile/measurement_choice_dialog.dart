import 'package:health_force_mockup/features/kpi/domain/enums/measurement_kind.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/app_dialog.dart';
import 'package:material_ui/material_ui.dart';

/// Asks what the user is measuring: "Co mierzysz?" with a row per choice.
/// Completes with the choice, or with null when the user gives up.
Future<MeasurementKind?> showMeasurementChoiceDialog(BuildContext context) =>
    showAppDialog<MeasurementKind>(
      context,
      builder: (context) => AppDialog(
        title: 'Co mierzysz?',
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          spacing: 8,
          children: [
            for (final (kind, icon, label) in _choices)
              _ChoiceRow(
                icon: icon,
                label: label,
                onTap: () => Navigator.of(context).pop(kind),
              ),
          ],
        ),
      ),
    );

const _choices = [
  (MeasurementKind.weight, Icons.monitor_weight_outlined, 'Waga'),
  (MeasurementKind.waist, Icons.straighten, 'Obwód w pasie'),
  (MeasurementKind.circumferences, Icons.straighten, 'Ramię, klatka, udo'),
  (MeasurementKind.photos, Icons.photo_camera_outlined, 'Zdjęcia sylwetki'),
];

class _ChoiceRow extends StatelessWidget {
  const _ChoiceRow({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Semantics(
    button: true,
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
        decoration: BoxDecoration(
          color: const Color(0xFFFFFFFF),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
          border: Border.all(color: const Color(0x1A292B26)),
        ),
        child: Row(
          spacing: 12,
          children: [
            Icon(icon, size: 18, color: AppColors.inkMuted),
            Expanded(
              child: Text(
                label,
                style: const TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.ink,
                ),
              ),
            ),
            const Icon(
              Icons.chevron_right,
              size: 18,
              color: AppColors.inkMuted,
            ),
          ],
        ),
      ),
    ),
  );
}
