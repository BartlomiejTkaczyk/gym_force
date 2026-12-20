import 'package:gym_force/shared/ui/formatters/number_format.dart';

export 'package:gym_force/shared/ui/formatters/number_format.dart'
    show formatDecimal, formatWhole;

/// Millilitres as litres without the unit, e.g. 1250 → "1,25" in Polish.
String formatLitersAmount(int ml, String locale) =>
    formatDecimal(ml / 1000, locale);
