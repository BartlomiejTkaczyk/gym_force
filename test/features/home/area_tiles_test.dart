import 'package:flutter/foundation.dart' show kIsWeb;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:gym_force/features/home/presentation/screens/widgets/area_tiles.dart';
import 'package:gym_force/shared/day_areas/day_area.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('only web defers mounting offscreen Tiles', (tester) async {
    final mounted = <int>{};
    final area = DayArea(
      id: 'test',
      name: (_) => 'Test',
      icon: Icons.water_drop,
      statusProvider: (_) => throw UnimplementedError(),
      tilesBuilder: (_) => [
        for (var i = 0; i < 20; i++)
          Builder(
            builder: (_) {
              mounted.add(i);
              return const SizedBox(height: 200);
            },
          ),
      ],
    );
    final tiles = AreaTiles(area: area);
    await tester.pumpWidget(
      ProviderScope(
        child: Directionality(
          textDirection: TextDirection.ltr,
          child: kIsWeb
              ? CustomScrollView(slivers: [tiles])
              : SingleChildScrollView(child: tiles),
        ),
      ),
    );
    expect(mounted, contains(0));
    expect(mounted.contains(19), !kIsWeb);
    final scroll = tester.state<ScrollableState>(find.byType(Scrollable));
    scroll.position.jumpTo(scroll.position.maxScrollExtent);
    await tester.pumpAndSettle();
    expect(mounted, contains(19));
  });
}
