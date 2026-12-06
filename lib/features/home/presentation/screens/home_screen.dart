import 'package:material_ui/material_ui.dart';

/// Home: the Pebbles of all Areas and the Tiles of the selected one.
///
/// [selectedAreaId] comes from the route. [onAreaSelected] changes the route
/// without leaving the screen; null clears the selection.
class HomeScreen extends StatelessWidget {
  const HomeScreen({
    super.key,
    required this.selectedAreaId,
    required this.onAreaSelected,
  });

  final String? selectedAreaId;
  final ValueChanged<String?> onAreaSelected;

  @override
  Widget build(BuildContext context) => const Scaffold();
}
