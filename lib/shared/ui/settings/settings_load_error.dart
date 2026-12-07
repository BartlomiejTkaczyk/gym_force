import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// Shown in place of a settings screen's content when its settings could not
/// be read, with a way to try again.
class SettingsLoadError extends StatelessWidget {
  const SettingsLoadError({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(24, 32, 24, 0),
    child: Column(
      spacing: 12,
      children: [
        const Text(
          'Nie udało się wczytać ustawień.',
          textAlign: TextAlign.center,
          style: TextStyle(fontSize: 15, color: AppColors.inkMuted),
        ),
        Semantics(
          button: true,
          child: GestureDetector(
            behavior: HitTestBehavior.opaque,
            onTap: onRetry,
            child: const Padding(
              padding: EdgeInsets.symmetric(horizontal: 12, vertical: 10),
              child: Text(
                'Spróbuj ponownie',
                style: TextStyle(
                  fontSize: 15,
                  fontWeight: FontWeight.w600,
                  color: AppColors.brand600,
                ),
              ),
            ),
          ),
        ),
      ],
    ),
  );
}
