/// Polish names of the days of the week, by [DateTime.weekday]
/// (Monday = 1).
abstract final class WeekdayNames {
  static const _short = ['Pn', 'Wt', 'Śr', 'Cz', 'Pt', 'Sb', 'Nd'];
  static const _abbreviated = [
    'pon.',
    'wt.',
    'śr.',
    'czw.',
    'pt.',
    'sob.',
    'niedz.',
  ];
  static const _full = [
    'poniedziałek',
    'wtorek',
    'środa',
    'czwartek',
    'piątek',
    'sobota',
    'niedziela',
  ];

  /// Two letters, e.g. "Pn".
  static String short(int weekday) => _short[weekday - 1];

  /// As in a list of days, e.g. "pon.".
  static String abbreviated(int weekday) => _abbreviated[weekday - 1];

  /// The whole name in lower case, e.g. "poniedziałek".
  static String full(int weekday) => _full[weekday - 1];
}
