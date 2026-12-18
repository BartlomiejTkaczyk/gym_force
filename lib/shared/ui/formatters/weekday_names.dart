import 'package:flutter/widgets.dart';
import 'package:gym_force/shared/l10n/l10n.dart';
import 'package:intl/intl.dart';

/// Names of the days of the week in the app's language, by
/// [DateTime.weekday] (Monday = 1).
class WeekdayNames {
  WeekdayNames(this._l10n);

  /// The names in the language [context] is shown in.
  WeekdayNames.of(BuildContext context) : this(context.l10n);

  final AppLocalizations _l10n;

  /// intl's names; its lists start on Sunday.
  late final _symbols = DateFormat(null, _l10n.localeName).dateSymbols;

  /// Two letters, e.g. "Pn"; a letter or two more in a language where two
  /// would not tell the days apart.
  String short(int weekday) => switch (weekday) {
    DateTime.monday => _l10n.commonWeekdayShortMonday,
    DateTime.tuesday => _l10n.commonWeekdayShortTuesday,
    DateTime.wednesday => _l10n.commonWeekdayShortWednesday,
    DateTime.thursday => _l10n.commonWeekdayShortThursday,
    DateTime.friday => _l10n.commonWeekdayShortFriday,
    DateTime.saturday => _l10n.commonWeekdayShortSaturday,
    DateTime.sunday => _l10n.commonWeekdayShortSunday,
    _ => throw RangeError.range(weekday, 1, 7, 'weekday'),
  };

  /// As in a list of days, e.g. "pon.".
  String abbreviated(int weekday) => _symbols.SHORTWEEKDAYS[weekday % 7];

  /// The whole name, e.g. "poniedziałek"; in English with a capital, e.g.
  /// "Monday".
  String full(int weekday) => _symbols.WEEKDAYS[weekday % 7];
}
