import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_riverpod/misc.dart';

/// Status of an Area on a given day, shown by its Pebble.
enum DayAreaStatus {
  /// Nothing needs to be done.
  none,

  /// Needs an action.
  todo,

  /// In progress.
  active,

  /// Done.
  done,

  /// Moved to later.
  postponed,

  /// Not done.
  missed,
}

/// What Home needs to know about an Area.
///
/// Each Area feature exposes one in its `<feature>_day_area.dart` file.
class DayArea {
  const DayArea({
    required this.id,
    required this.name,
    required this.icon,
    required this.statusProvider,
    this.tilesBuilder,
  });

  /// Stable identifier; also the Area's segment of the Home route.
  final String id;

  /// Name shown with the Pebble.
  final String name;

  final IconData icon;

  /// Provider of the Area's status on [date]. A failed read is an
  /// [AsyncError].
  final ProviderListenable<AsyncValue<DayAreaStatus>> Function(DateTime date)
  statusProvider;

  /// The Area's Tiles, in display order. Null when the Area has only a Pebble.
  final List<Widget> Function(WidgetRef ref)? tilesBuilder;
}
