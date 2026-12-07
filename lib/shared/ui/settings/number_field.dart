import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/core/values/stepped_range.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/settings/field_box.dart';
import 'package:material_ui/material_ui.dart';

/// A whole number typed in, with its [unit] after it.
///
/// While typing, the field may be empty or out of [range]; only a number in
/// the range is passed on, and leaving the field shows the current [value]
/// again. The field has no error state.
class NumberField extends HookWidget {
  const NumberField({
    super.key,
    required this.label,
    required this.value,
    required this.range,
    this.unit,
    required this.onChanged,
  });

  /// Names the value for screen readers, e.g. "Kalorie".
  final String label;
  final int value;
  final SteppedRange range;
  final String? unit;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: '$value');
    final focusNode = useFocusNode();
    final typing = useListenableSelector(focusNode, () => focusNode.hasFocus);

    // Unless the user is typing, the field shows the current value.
    useEffect(() {
      if (!typing && controller.text != '$value') controller.text = '$value';
      return null;
    }, [value, typing]);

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
                keyboardType: TextInputType.number,
                inputFormatters: [FilteringTextInputFormatter.digitsOnly],
                textAlign: TextAlign.right,
                cursorColor: AppColors.brand600,
                style: fieldTextStyle.copyWith(
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
                decoration: const InputDecoration.collapsed(hintText: null),
                onChanged: (text) {
                  final number = int.tryParse(text);
                  if (number != null && range.contains(number)) {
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
