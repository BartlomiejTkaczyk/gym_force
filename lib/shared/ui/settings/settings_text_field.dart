import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/settings/field_box.dart';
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

  /// [TextInputType.url] and [TextInputType.emailAddress] also turn off
  /// capital letters and corrections.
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

    // An address is typed as it is.
    final verbatim =
        keyboardType == TextInputType.url ||
        keyboardType == TextInputType.emailAddress;

    return FieldBox(
      child: Semantics(
        label: label,
        child: TextField(
          controller: controller,
          focusNode: focusNode,
          keyboardType: keyboardType,
          textCapitalization: verbatim
              ? TextCapitalization.none
              : TextCapitalization.sentences,
          autocorrect: !verbatim,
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
