import 'package:gym_force/shared/ui/formatters/number_format.dart';

/// Millilitres as litres, e.g. "2 l" or "1,75 l" in Polish.
String formatLiters(int ml, String locale) =>
    '${formatDecimal(ml / 1000, locale)} l';
