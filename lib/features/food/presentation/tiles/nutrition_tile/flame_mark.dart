import 'package:material_ui/material_ui.dart';

/// The flame that stands for the calories: pale orange inside, an orange
/// outline.
class FlameMark extends StatelessWidget {
  const FlameMark({super.key, required this.size});

  final double size;

  @override
  Widget build(BuildContext context) => Stack(
    children: [
      Icon(
        Icons.local_fire_department,
        size: size,
        color: const Color(0xFFFFC499),
      ),
      Icon(
        Icons.local_fire_department_outlined,
        size: size,
        color: const Color(0xFFB45B2D),
      ),
    ],
  );
}
