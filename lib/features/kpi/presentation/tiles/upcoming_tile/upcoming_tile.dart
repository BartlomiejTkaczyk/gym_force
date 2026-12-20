import 'dart:typed_data';

import 'package:gym_force/core/result/result.dart';
import 'package:gym_force/features/kpi/domain/entities/circumference_measurement.dart';
import 'package:gym_force/features/kpi/domain/entities/upcoming_measurements.dart';
import 'package:gym_force/features/kpi/domain/entities/weight_measurement.dart';
import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/domain/enums/measurement_kind.dart';
import 'package:gym_force/features/kpi/domain/values/calendar_day.dart';
import 'package:gym_force/features/kpi/presentation/formatters/kpi_format.dart';
import 'package:gym_force/features/kpi/presentation/providers/measurement_plan_provider.dart';
import 'package:gym_force/features/kpi/presentation/tiles/upcoming_tile/measurement_choice_dialog.dart';
import 'package:gym_force/features/kpi/presentation/tiles/upcoming_tile/values_dialog.dart';
import 'package:gym_force/features/kpi/presentation/view_models/circumference_measurements_view_model.dart';
import 'package:gym_force/features/kpi/presentation/view_models/progress_photos_view_model.dart';
import 'package:gym_force/features/kpi/presentation/view_models/weight_measurements_view_model.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/clock/today_provider.dart';
import 'package:gym_force/shared/theme/app_colors.dart';
import 'package:gym_force/shared/ui/pick_photos.dart';
import 'package:gym_force/shared/ui/tile_card.dart';
import 'package:hooks_riverpod/hooks_riverpod.dart';
import 'package:material_ui/material_ui.dart';

/// Następne pomiary: what is to be measured next, by day, soonest first,
/// with the days left; the late ones come first as "zaległe". "Dodaj
/// pomiar" asks what was measured and takes its values, or body photos,
/// for today.
class UpcomingTile extends ConsumerWidget {
  const UpcomingTile({super.key});

  /// The most photos to add at once.
  static const _photoLimit = 6;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final today = ref.watch(todayProvider);
    final plan = ref.watch(measurementPlanProvider);
    final weights = ref.watch(weightMeasurementsViewModelProvider);
    final circumferences = ref.watch(
      circumferenceMeasurementsViewModelProvider,
    );
    final photos = ref.watch(progressPhotosViewModelProvider);

    final failed = [
      plan,
      weights,
      circumferences,
      photos,
    ].any((part) => part.hasError && !part.hasValue);
    final planValue = plan.value;
    final weightList = weights.value;
    final circumferenceList = circumferences.value;
    final photoList = photos.value;

    Future<Result<void>> saveCircumferences(Map<BodyPart, int> values) => ref
        .read(circumferenceMeasurementsViewModelProvider.notifier)
        .save(today, values);

    /// Stores [images] as today's photos. If that fails, the message offers
    /// to store the same photos again, so they need not be picked anew.
    Future<void> addPhotos(List<Uint8List> images) async {
      if (!context.mounted) return;
      final result = await ref
          .read(progressPhotosViewModelProvider.notifier)
          .add(today, images);
      if (result is! Err<void> || !context.mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(context.l10n.kpiPhotosAddFailed),
          action: SnackBarAction(
            label: context.l10n.commonRetry,
            onPressed: () => addPhotos(images),
          ),
        ),
      );
    }

    Future<void> add() async {
      final kind = await showMeasurementChoiceDialog(context);
      if (kind == null || !context.mounted) return;
      final l10n = context.l10n;

      switch (kind) {
        case MeasurementKind.weight:
          final latest = weightList?.lastOrNull;
          await showValuesDialog<MeasurementKind>(
            context,
            title: context.l10n.kpiMeasurementsWeightToday,
            note: latest == null
                ? null
                : l10n.kpiMeasurementsPrevious(
                    '${l10n.formatKg(latest.grams)} kg',
                    formatShortDate(latest.date, l10n.localeName),
                  ),
            fields: [
              ValueField(
                key: MeasurementKind.weight,
                label: context.l10n.commonWeight,
                unit: 'kg',
                minTenths: WeightMeasurement.minGrams ~/ 100,
                maxTenths: WeightMeasurement.maxGrams ~/ 100,
                initialTenths: latest == null ? null : latest.grams ~/ 100,
              ),
            ],
            // The only field, and one that must be filled.
            onSave: (values) => ref
                .read(weightMeasurementsViewModelProvider.notifier)
                .save(today, values[MeasurementKind.weight]! * 100),
          );
        case MeasurementKind.waist:
          final latest = _latestOf(circumferenceList, BodyPart.waist);
          await showValuesDialog<BodyPart>(
            context,
            title: context.l10n.kpiMeasurementsWaistToday,
            note: latest == null
                ? null
                : l10n.kpiMeasurementsPrevious(
                    '${l10n.formatCm(latest.mm)} cm',
                    formatShortDate(latest.date, l10n.localeName),
                  ),
            fields: [_fieldOf(l10n, BodyPart.waist, latest)],
            onSave: saveCircumferences,
          );
        case MeasurementKind.circumferences:
          final fields = [
            for (final part in BodyPart.limbs)
              _fieldOf(
                l10n,
                part,
                _latestOf(circumferenceList, part),
                optional: true,
              ),
          ];
          await showValuesDialog<BodyPart>(
            context,
            title: context.l10n.kpiMeasurementsCircumferencesToday,
            note: [
              l10n.kpiMeasurementsOptional,
              if (fields.any((field) => field.hintTenths != null))
                l10n.kpiMeasurementsPreviousHint,
            ].join(' '),
            fields: fields,
            onSave: saveCircumferences,
          );
        case MeasurementKind.photos:
          switch (await pickPhotos(limit: _photoLimit)) {
            case Ok(value: final images) when images.isNotEmpty:
              await addPhotos(images);
            case Ok():
              // Cancelled: nothing to say.
              break;
            case Err():
              if (!context.mounted) return;
              ScaffoldMessenger.of(context).showSnackBar(
                SnackBar(content: Text(context.l10n.commonPhotosLoadFailed)),
              );
          }
        case MeasurementKind.summary:
          // Not on the list of choices.
          break;
      }
    }

    return TileCard(
      icon: Icons.event_outlined,
      title: context.l10n.kpiMeasurementsTitle,
      child:
          planValue != null &&
              weightList != null &&
              circumferenceList != null &&
              photoList != null
          ? _Upcoming(
              days: upcomingMeasurements(
                plan: planValue,
                today: today,
                lastWeightDate: weightList.lastOrNull?.date,
                lastWaistDate: _latestOf(
                  circumferenceList,
                  BodyPart.waist,
                )?.date,
                lastCircumferenceDate: circumferenceList
                    .where((entry) => entry.part != BodyPart.waist)
                    .lastOrNull
                    ?.date,
                lastPhotoDate: photoList.lastOrNull?.date,
              ),
              today: today,
              onAdd: add,
            )
          : failed
          ? Text(
              context.l10n.kpiMeasurementsLoadFailed,
              style: const TextStyle(fontSize: 13, color: AppColors.inkMuted),
            )
          : const SizedBox(height: 96),
    );
  }
}

/// The latest measurement of [part]; [list] is oldest first.
CircumferenceMeasurement? _latestOf(
  List<CircumferenceMeasurement>? list,
  BodyPart part,
) => list?.where((entry) => entry.part == part).lastOrNull;

/// The field of [part] in the values pop-up.
///
/// A field that must be filled starts with the [latest] length. An
/// [optional] one starts empty and shows that length in grey only: a part
/// not measured today must not be saved again as today's.
ValueField<BodyPart> _fieldOf(
  AppLocalizations l10n,
  BodyPart part,
  CircumferenceMeasurement? latest, {
  bool optional = false,
}) => ValueField(
  key: part,
  label: l10n.bodyPartLabel(part),
  unit: 'cm',
  minTenths: part.rangeMm.min,
  maxTenths: part.rangeMm.max,
  initialTenths: optional ? null : latest?.mm,
  hintTenths: optional ? latest?.mm : null,
  optional: optional,
);

/// The days with their measurements, and "Dodaj pomiar" under them.
class _Upcoming extends StatelessWidget {
  const _Upcoming({
    required this.days,
    required this.today,
    required this.onAdd,
  });

  final List<UpcomingDay> days;
  final DateTime today;
  final VoidCallback onAdd;

  /// "zaległe", "dziś", "za 1 dzień", "za 5 dni".
  String _whenLabel(UpcomingDay day, AppLocalizations l10n) {
    if (day.isLate) return l10n.kpiMeasurementsOverdue;
    final left = today.daysUntil(day.date);
    return left == 0
        ? l10n.kpiMeasurementsToday
        : l10n.kpiMeasurementsDueIn(left);
  }

  @override
  Widget build(BuildContext context) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (days.isEmpty)
        Text(
          context.l10n.kpiMeasurementsNoneScheduled,
          style: const TextStyle(fontSize: 12.5, color: AppColors.inkMuted),
        )
      else
        for (final (index, day) in days.indexed) ...[
          if (index > 0)
            const SizedBox(
              height: 1,
              child: ColoredBox(color: Color(0x1A292B26)),
            ),
          Padding(
            padding: EdgeInsets.only(top: index == 0 ? 0 : 10, bottom: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              spacing: 12,
              children: [
                SizedBox(
                  width: 96,
                  child: Text(
                    _whenLabel(day, context.l10n),
                    style: day.isLate || today.isSameDay(day.date)
                        ? const TextStyle(
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            color: Color(0xFF733818),
                          )
                        : const TextStyle(
                            fontSize: 13,
                            color: AppColors.inkMuted,
                          ),
                  ),
                ),
                Expanded(
                  child: Text(
                    day.kinds
                        .map(context.l10n.measurementKindLabel)
                        .join(' · '),
                    style: const TextStyle(
                      fontSize: 14,
                      height: 1.375,
                      fontWeight: FontWeight.w500,
                      color: AppColors.ink,
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      const SizedBox(height: 2),
      Semantics(
        button: true,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: onAdd,
          child: Container(
            height: 48,
            decoration: const BoxDecoration(
              color: AppColors.night900,
              borderRadius: BorderRadius.all(Radius.circular(16)),
              boxShadow: [
                BoxShadow(
                  color: Color(0x26000000),
                  offset: Offset(0, 4),
                  blurRadius: 6,
                  spreadRadius: -1,
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              spacing: 6,
              children: [
                const Icon(Icons.add, size: 18, color: Color(0xFFFFFFFF)),
                Text(
                  context.l10n.kpiMeasurementsAdd,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.w600,
                    color: Color(0xFFFFFFFF),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    ],
  );
}
