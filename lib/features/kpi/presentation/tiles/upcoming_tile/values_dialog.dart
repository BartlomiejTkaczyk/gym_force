import 'package:flutter/services.dart';
import 'package:flutter_hooks/flutter_hooks.dart';
import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/app_dialog.dart';
import 'package:gym_force/shared/ui/formatters/tenths.dart';
import 'package:material_ui/material_ui.dart';

/// A number to type into the values pop-up, counted in tenths.
class ValueField<K> {
  const ValueField({
    required this.key,
    required this.label,
    required this.unit,
    required this.minTenths,
    required this.maxTenths,
    this.initialTenths,
    this.hintTenths,
    this.optional = false,
  });

  final K key;
  final String label;
  final String unit;
  final int minTenths;
  final int maxTenths;

  /// What the field holds at first; empty without it.
  final int? initialTenths;

  /// What the field shows in grey while it is empty, e.g. the value measured
  /// last. It is a reminder only: it is never saved.
  final int? hintTenths;

  /// Whether the field may stay empty.
  final bool optional;
}

/// Asks for the values of [fields], side by side, and stores those typed in,
/// in tenths by key, with [onSave].
///
/// "Zapisz" works once every field holds a number in its range, or is empty
/// and optional, and at least one is filled. The pop-up closes once the
/// values are stored. If storing fails, it stays open with the values typed
/// in, says so, and "Zapisz" can be tapped again.
Future<void> showValuesDialog<K>(
  BuildContext context, {
  required String title,
  String? note,
  required List<ValueField<K>> fields,
  required Future<Result<void>> Function(Map<K, int> values) onSave,
}) => showAppDialog<void>(
  context,
  builder: (context) => _ValuesDialog<K>(
    title: title,
    note: note,
    fields: fields,
    onSave: onSave,
  ),
);

class _ValuesDialog<K> extends HookWidget {
  const _ValuesDialog({
    required this.title,
    required this.note,
    required this.fields,
    required this.onSave,
  });

  final String title;
  final String? note;
  final List<ValueField<K>> fields;
  final Future<Result<void>> Function(Map<K, int> values) onSave;

  @override
  Widget build(BuildContext context) {
    final controllers = [
      for (final field in fields)
        useTextEditingController(
          text: switch (field.initialTenths) {
            final tenths? => formatTenths(tenths, context.l10n.localeName),
            null => '',
          },
        ),
    ];
    // Rebuilds on every key typed, so "Zapisz" follows the fields.
    useListenable(Listenable.merge(controllers));
    final saving = useState(false);
    final failed = useState(false);

    bool isEmpty(int index) => controllers[index].text.trim().isEmpty;
    bool isValid(int index) {
      final field = fields[index];
      if (isEmpty(index)) return field.optional;
      final tenths = parseTenths(controllers[index].text);
      return tenths != null &&
          tenths >= field.minTenths &&
          tenths <= field.maxTenths;
    }

    final indexes = [for (var i = 0; i < fields.length; i++) i];
    final ready = indexes.every(isValid) && !indexes.every(isEmpty);

    Future<void> save() async {
      if (!ready || saving.value) return;
      saving.value = true;
      failed.value = false;
      final result = await onSave({
        for (final index in indexes)
          if (!isEmpty(index))
            fields[index].key: parseTenths(controllers[index].text)!,
      });
      if (!context.mounted) return;
      if (result is Err<void>) {
        saving.value = false;
        failed.value = true;
        return;
      }
      Navigator.of(context).pop();
    }

    final note = this.note;

    // While storing, the pop-up neither closes nor takes changes: "Anuluj"
    // must not seem to stop what is already being stored.
    return PopScope(
      canPop: !saving.value,
      child: AppDialog(
        title: title,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              spacing: 8,
              children: [
                for (final index in indexes)
                  Expanded(
                    child: _Field(
                      field: fields[index],
                      controller: controllers[index],
                      autofocus: index == 0,
                      readOnly: saving.value,
                      invalid: !isValid(index) && !isEmpty(index),
                      onSubmitted: save,
                    ),
                  ),
              ],
            ),
            if (failed.value)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Semantics(
                  liveRegion: true,
                  child: Text(
                    context.l10n.kpiMeasurementsSaveFailed,
                    style: const TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w500,
                      color: AppColors.danger,
                    ),
                  ),
                ),
              ),
            if (note != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(
                  note,
                  style: const TextStyle(
                    fontSize: 12,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            const SizedBox(height: 20),
            Row(
              spacing: 8,
              children: [
                Expanded(
                  child: AppDialogButton(
                    label: context.l10n.commonCancel,
                    onTap: saving.value
                        ? null
                        : () => Navigator.of(context).pop(),
                  ),
                ),
                Expanded(
                  child: AppDialogButton(
                    label: context.l10n.commonSave,
                    primary: true,
                    onTap: ready && !saving.value ? save : null,
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

/// One number with its name over it and its unit after it.
class _Field<K> extends HookWidget {
  const _Field({
    required this.field,
    required this.controller,
    required this.autofocus,
    required this.readOnly,
    required this.invalid,
    required this.onSubmitted,
  });

  final ValueField<K> field;
  final TextEditingController controller;
  final bool autofocus;

  /// Whether the number is being stored and cannot be changed meanwhile.
  final bool readOnly;

  /// Whether the number typed is out of range.
  final bool invalid;
  final VoidCallback onSubmitted;

  @override
  Widget build(BuildContext context) {
    final focusNode = useFocusNode();
    final focused = useListenableSelector(focusNode, () => focusNode.hasFocus);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      spacing: 4,
      children: [
        Text(
          field.label,
          style: const TextStyle(
            fontSize: 12,
            fontWeight: FontWeight.w500,
            color: AppColors.inkMuted,
          ),
        ),
        Container(
          height: 48,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          decoration: BoxDecoration(
            color: const Color(0xFFFFFFFF),
            borderRadius: const BorderRadius.all(Radius.circular(16)),
            border: Border.all(
              color: invalid
                  ? AppColors.danger
                  : focused
                  ? AppColors.brand600
                  : const Color(0x26292B26),
              width: focused || invalid ? 2 : 1,
              strokeAlign: BorderSide.strokeAlignOutside,
            ),
          ),
          child: Row(
            spacing: 4,
            children: [
              Expanded(
                child: Semantics(
                  label: context.l10n.kpiMeasurementFieldLabel(
                    field.label,
                    field.unit,
                  ),
                  child: TextField(
                    controller: controller,
                    focusNode: focusNode,
                    autofocus: autofocus,
                    readOnly: readOnly,
                    keyboardType: const TextInputType.numberWithOptions(
                      decimal: true,
                    ),
                    inputFormatters: [
                      FilteringTextInputFormatter.allow(
                        RegExp(r'^\d{0,3}[.,]?\d?'),
                      ),
                    ],
                    textInputAction: TextInputAction.done,
                    onSubmitted: (_) => onSubmitted(),
                    cursorColor: AppColors.brand600,
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w600,
                      fontFeatures: [FontFeature.tabularFigures()],
                      color: AppColors.ink,
                    ),
                    decoration: InputDecoration.collapsed(
                      hintText: switch (field.hintTenths) {
                        final tenths? => formatTenths(
                          tenths,
                          context.l10n.localeName,
                        ),
                        null => null,
                      },
                      hintStyle: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.w500,
                        fontFeatures: [FontFeature.tabularFigures()],
                        color: Color(0x59292B26),
                      ),
                    ),
                  ),
                ),
              ),
              ExcludeSemantics(
                child: Text(
                  field.unit,
                  style: const TextStyle(
                    fontSize: 14,
                    color: AppColors.inkMuted,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
