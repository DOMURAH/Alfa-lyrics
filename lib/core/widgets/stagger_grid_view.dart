import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_premium_app/core/utils/animation_constants.dart';

/// A builder that applies stagger animations to grid items.
/// Each item gets a delayed entrance based on its index.
class StaggerGridItem extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration staggerDelay;

  const StaggerGridItem({
    required this.index,
    required this.child,
    this.staggerDelay = AnimConst.staggerMedium,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return child.animate(
      delay: AnimConst.staggerForIndex(index, step: staggerDelay),
    )
        .fadeIn(duration: AnimConst.normal, curve: AnimConst.entrance)
        .slideY(
          begin: 0.18,
          end: 0,
          duration: AnimConst.normal,
          curve: AnimConst.entrance,
        )
        .scale(
          begin: const Offset(0.92, 0.92),
          end: const Offset(1, 1),
          duration: AnimConst.normal,
          curve: AnimConst.bounce,
        );
  }
}

/// A builder that applies stagger animations to list items.
class StaggerListItem extends StatelessWidget {
  final int index;
  final Widget child;
  final Duration staggerDelay;

  const StaggerListItem({
    required this.index,
    required this.child,
    this.staggerDelay = AnimConst.staggerSmall,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return child.animate(
      delay: AnimConst.staggerForIndex(index, step: staggerDelay),
    )
        .fadeIn(duration: AnimConst.normal, curve: AnimConst.entrance)
        .slideX(
          begin: -0.08,
          end: 0,
          duration: AnimConst.normal,
          curve: AnimConst.entrance,
        );
  }
}
