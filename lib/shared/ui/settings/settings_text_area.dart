import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/settings/field_box.dart';
import 'package:material_ui/material_ui.dart';

/// Several lines of text typed in, e.g. the steps of an exercise. Takes the
/// width it is given and grows with the text.
///
/// Every change is passed on at once. While the user types, the field keeps
/// its own text; otherwise it shows [value].
class SettingsTextArea extends HookWidget {
  const SettingsTextArea({
    super.key,
    required this.label,
    required this.value,
    this.placeholder,
    this.minLines = 4,
    required this.onChanged,
  });

  /// Names the field for screen readers, e.g. "Jak wykonać".
  final String label;
  final String value;

  /// Shown while the field is empty.
  final String? placeholder;
  final int minLines;
  final ValueChanged<String> onChanged;

  static final _style = fieldTextStyle.copyWith(
    fontSize: 15,
    height: 1.35,
    fontWeight: FontWeight.w400,
  );

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: value);
    final focusNode = useFocusNode();
    final typing = useListenableSelector(focusNode, () => focusNode.hasFocus);

    useEffect(() {
      if (!typing && controller.text != value) controller.text = value;
      return null;
    }, [value, typing]);

    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: const Color(0xB3FFFFFF),
        borderRadius: const BorderRadius.all(Radius.circular(12)),
        border: Border.all(color: const Color(0x1A292B26)),
      ),
      child: Semantics(
        label: label,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          minLines: minLines,
          maxLines: null,
          keyboardType: TextInputType.multiline,
          textCapitalization: TextCapitalization.sentences,
          cursorColor: AppColors.brand600,
          style: _style,
          decoration: InputDecoration.collapsed(
            hintText: placeholder,
            hintStyle: _style.copyWith(color: AppColors.inkSubtle),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
