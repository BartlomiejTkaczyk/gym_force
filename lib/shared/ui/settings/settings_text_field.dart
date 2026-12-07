import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';
import 'package:health_force_mockup/shared/ui/settings/field_box.dart';
import 'package:material_ui/material_ui.dart';

/// A line of text typed in, e.g. a name or a dose. Takes the width it is
/// given.
///
/// Every change is passed on at once. While the user types, the field keeps
/// its own text; otherwise it shows [value].
class SettingsTextField extends HookWidget {
  const SettingsTextField({
    super.key,
    required this.label,
    required this.value,
    this.placeholder,
    this.autofocus = false,
    this.keyboardType = TextInputType.text,
    required this.onChanged,
  });

  /// Names the field for screen readers, e.g. "Nazwa suplementu".
  final String label;
  final String value;

  /// Shown while the field is empty.
  final String? placeholder;

  /// Puts the cursor in the field, also when it turns true after the field
  /// appeared.
  final bool autofocus;

  /// [TextInputType.url] also turns off capital letters.
  final TextInputType keyboardType;
  final ValueChanged<String> onChanged;

  @override
  Widget build(BuildContext context) {
    final controller = useTextEditingController(text: value);
    final focusNode = useFocusNode();
    final typing = useListenableSelector(focusNode, () => focusNode.hasFocus);

    useEffect(() {
      if (!typing && controller.text != value) controller.text = value;
      return null;
    }, [value, typing]);

    useEffect(() {
      if (autofocus) focusNode.requestFocus();
      return null;
    }, [autofocus]);

    return FieldBox(
      child: Semantics(
        label: label,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textCapitalization: keyboardType == TextInputType.url
              ? TextCapitalization.none
              : TextCapitalization.sentences,
          autocorrect: keyboardType != TextInputType.url,
          cursorColor: AppColors.brand600,
          style: fieldTextStyle,
          decoration: InputDecoration.collapsed(
            hintText: placeholder,
            hintStyle: fieldTextStyle.copyWith(
              fontWeight: FontWeight.w400,
              color: AppColors.inkSubtle,
            ),
          ),
          onChanged: onChanged,
        ),
      ),
    );
  }
}
