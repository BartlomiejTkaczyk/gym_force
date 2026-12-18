import 'package:gym_force/features/kpi/domain/enums/body_part.dart';
import 'package:gym_force/features/kpi/domain/enums/measurement_kind.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:gym_force/shared/ui/formatters/number_format.dart';
import 'package:intl/intl.dart';

/// A short date with the day and abbreviated month in local order.
String formatShortDate(DateTime date, String locale) =>
    DateFormat.MMMd(locale).format(date);

/// A compact numeric date for chart axes and table headers.
String formatAxisDate(DateTime date, String locale) =>
    DateFormat.Md(locale).format(date);

extension KpiFormat on AppLocalizations {
  /// Grams as kilograms without the unit.
  String formatKg(int grams) => formatDecimal(grams / 1000, localeName);

  /// Millimetres as centimetres without the unit.
  String formatCm(int mm) => formatDecimal(mm / 10, localeName);

  /// A difference displayed alongside its sign, including ± for zero.
  String formatSigned(num value) {
    final rounded = (value * 10).round() / 10;
    final sign = rounded > 0
        ? '+'
        : rounded < 0
        ? '−'
        : '±';
    return '$sign${formatDecimal(rounded.abs(), localeName)}';
  }

  /// The name of a measurement in a list or dialog.
  String measurementKindLabel(MeasurementKind kind) => switch (kind) {
    MeasurementKind.weight => commonWeight,
    MeasurementKind.waist => kpiMeasurementsWaist,
    MeasurementKind.circumferences => kpiMeasurementsCircumferences,
    MeasurementKind.photos => commonProgressPhotos,
    MeasurementKind.summary => kpiMeasurementsSummary,
  };

  /// The name of a body part independently from the kind of measurement.
  String bodyPartLabel(BodyPart part) => switch (part) {
    BodyPart.waist => kpiBodyWaist,
    BodyPart.arm => kpiBodyArm,
    BodyPart.chest => kpiBodyChest,
    BodyPart.thigh => kpiBodyThigh,
  };
}
