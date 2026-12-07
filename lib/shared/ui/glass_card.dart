import 'dart:ui';

import 'package:flutter/widgets.dart';

/// A frosted-glass surface: translucent white over a blurred background, with
/// a light edge and a soft shadow.
class GlassCard extends StatelessWidget {
  const GlassCard({super.key, this.padding = EdgeInsets.zero, this.child});

  static const _radius = BorderRadius.all(Radius.circular(28));

  final EdgeInsetsGeometry padding;
  final Widget? child;

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(
      borderRadius: _radius,
      boxShadow: [
        BoxShadow(
          color: Color(0x38232864),
          offset: Offset(0, 12),
          blurRadius: 32,
          spreadRadius: -14,
        ),
      ],
    ),
    child: ClipRRect(
      borderRadius: _radius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: const Color(0x8CFFFFFF),
            borderRadius: _radius,
            border: Border.all(color: const Color(0xB3FFFFFF)),
          ),
          child: Padding(padding: padding, child: child),
        ),
      ),
    ),
  );
}
