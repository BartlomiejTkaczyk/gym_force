import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/formatters/tenths.dart';
import 'package:gym_force/shared/ui/settings/field_box.dart';
import 'package:material_ui/material_ui.dart';

/// A number with one decimal place typed in, with its [unit] after it. It
/// is counted in tenths: 5 stands for "0,5".
///
/// While typing, the field may be empty or out of range; only a number from
/// [min] to [max] is passed on, and leaving the field shows the current
/// value again. The field has no error state.
class DecimalField extends HookWidget {
  const DecimalField({
    super.key,
    required this.label,
    required this.tenths,
    required this.min,
    required this.max,
    this.unit,
    required this.onChanged,
  });

  /// Names the value for screen readers, e.g. "Stała waga".
  final String label;
  final int tenths;

  /// The least and the most, in tenths.
  final int min;
  final int max;
  final String? unit;

  /// Called with the number typed, in tenths.
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final shown = formatTenths(tenths, context.l10n.localeName);
    final controller = useTextEditingController(text: shown);
    final focusNode = useFocusNode();
    final typing = useListenableSelector(focusNode, () => focusNode.hasFocus);

    // Unless the user is typing, the field shows the current value.
    useEffect(() {
      if (!typing && controller.text != shown) controller.text = shown;
      return null;
    }, [shown, typing]);

    final unit = this.unit;

    return Row(
      mainAxisSize: MainAxisSize.min,
      spacing: 6,
      children: [
        SizedBox(
          width: 80,
          child: FieldBox(
            child: Semantics(
              label: label,
              child: TextField(
                controller: controller,
                focusNode: focusNode,
                keyboardType: const TextInputType.numberWithOptions(
                  decimal: true,
                ),
                inputFormatters: [
                  FilteringTextInputFormatter.allow(RegExp(r'^\d*[.,]?\d?')),
                ],
                textAlign: TextAlign.right,
                cursorColor: AppColors.brand600,
                style: fieldTextStyle.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
                decoration: const InputDecoration.collapsed(hintText: null),
                onChanged: (text) {
                  final number = parseTenths(text);
                  if (number != null && number >= min && number <= max) {
                    onChanged(number);
                  }
                },
              ),
            ),
          ),
        ),
        if (unit != null)
          SizedBox(
            width: 32,
            child: Text(
              unit,
              style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
            ),
          ),
      ],
    );
  }
}
