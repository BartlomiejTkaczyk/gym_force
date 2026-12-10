import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// The text typed into a field on a settings screen.
const fieldTextStyle = TextStyle(
  fontSize: 16,
  fontWeight: FontWeight.w600,
  color: AppColors.ink,
);

/// The rounded white box of a field on a settings screen, e.g. a name typed
/// in or a time to pick.
class FieldBox extends StatelessWidget {
  const FieldBox({super.key, this.height = 40, required this.child});

  final double height;
  final Widget child;

  @override
  Widget build(BuildContext context) => Container(
    height: height,
    padding: const EdgeInsets.symmetric(horizontal: 10),
    alignment: Alignment.centerLeft,
    decoration: BoxDecoration(
      color: const Color(0xB3FFFFFF),
      borderRadius: const BorderRadius.all(Radius.circular(12)),
      border: Border.all(color: const Color(0x1A292B26)),
    ),
    child: child,
  );
}
