import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';

/// The Tiles of [area], one under another, in the order the Area gives them.
///
/// Asks the Area for its Tiles itself: the list may depend on the Area's
/// state, and then only this widget rebuilds.
class AreaTiles extends ConsumerWidget {
  const AreaTiles({super.key, required this.area});

  final DayArea area;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final tiles = area.tilesBuilder?.call(ref) ?? const <Widget>[];
    if (kIsWeb) {
      // Only mount Tiles near the viewport, including their provider watches.
      return SliverList.separated(
        itemCount: tiles.length,
        itemBuilder: (_, index) => tiles[index],
        separatorBuilder: (_, _) => const SizedBox(height: 12),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      spacing: 12,
      children: tiles,
    );
  }
}
