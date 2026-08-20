import 'dart:ui';

import 'package:flutter/material.dart';

class PremiumGlassCard extends StatelessWidget {
  final Widget child;
  final double blur;
  final BorderRadius borderRadius;
  final Color color;
  final EdgeInsetsGeometry padding;

  const PremiumGlassCard({
    required this.child,
    this.blur = 16,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.color = const Color.fromRGBO(255, 255, 255, 0.12),
    this.padding = const EdgeInsets.all(16),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
        child: Container(
          width: double.infinity,
          padding: padding,
          decoration: BoxDecoration(
            color: color,
            borderRadius: borderRadius,
            border: Border.all(color: Colors.white.withOpacity(0.08)),
          ),
          child: child,
        ),
      ),
    );
  }
}
