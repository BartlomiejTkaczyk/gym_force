import 'package:flutter/widgets.dart';
import 'package:health_force_mockup/shared/theme/app_colors.dart';

/// The backdrop of every screen: plain warm paper under the cards.
class AppBackground extends StatelessWidget {
  const AppBackground({super.key});

  @override
  Widget build(BuildContext context) =>
      const ColoredBox(color: AppColors.mist, child: SizedBox.expand());
}
