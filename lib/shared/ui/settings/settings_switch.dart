import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:material_ui/material_ui.dart';

/// A switch for a setting that is on or off: a dark pill when on, a pale
/// one when off, with a white knob that slides across.
class SettingsSwitch extends StatelessWidget {
  const SettingsSwitch({
    super.key,
    required this.label,
    required this.value,
    required this.onChanged,
  });

  /// Names the setting for screen readers.
  final String label;
  final bool value;
  final ValueChanged<bool> onChanged;

  static const _duration = Duration(milliseconds: 200);

  @override
  Widget build(BuildContext context) => Semantics(
    label: label,
    toggled: value,
    // Leaving out what is below takes its tap away from screen readers too.
    excludeSemantics: true,
    onTap: () => onChanged(!value),
    child: GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: () => onChanged(!value),
      child: AnimatedContainer(
        duration: _duration,
        width: 51,
        height: 31,
        padding: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          color: value ? AppColors.night900 : const Color(0x26292B26),
          borderRadius: const BorderRadius.all(Radius.circular(16)),
        ),
        child: AnimatedAlign(
          duration: _duration,
          curve: Curves.easeOut,
          alignment: value ? Alignment.centerRight : Alignment.centerLeft,
          child: const DecoratedBox(
            decoration: BoxDecoration(
              color: Color(0xFFFFFFFF),
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                  color: Color(0x33000000),
                  offset: Offset(0, 1),
                  blurRadius: 3,
                ),
              ],
            ),
            child: SizedBox.square(dimension: 27),
          ),
        ),
      ),
    ),
  );
}
