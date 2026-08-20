import 'package:animate_do/animate_do.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_premium_app/core/utils/animation_constants.dart';

/// A premium page wrapper that provides cinematic entrance animations
/// for page titles, subtitles, and staggered content sections.
///
/// Usage:
/// ```dart
/// PremiumPageWrapper(
///   title: 'Dashboard',
///   subtitle: 'Your smart control center...',
///   child: YourPageContent(),
/// )
/// ```
class PremiumPageWrapper extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Widget child;
  final Duration titleDelay;
  final Duration subtitleDelay;
  final Duration childDelay;

  const PremiumPageWrapper({
    required this.title,
    this.subtitle,
    required this.child,
    this.titleDelay = Duration.zero,
    this.subtitleDelay = const Duration(milliseconds: 100),
    this.childDelay = const Duration(milliseconds: 200),
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        FadeInDown(
          delay: titleDelay,
          duration: AnimConst.normal,
          curve: AnimConst.entrance,
          child: Text(
            title,
            style: const TextStyle(
              fontSize: 32,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
        if (subtitle != null) ...[
          const SizedBox(height: 14),
          FadeIn(
            delay: titleDelay + subtitleDelay,
            duration: AnimConst.normal,
            curve: AnimConst.entrance,
            child: Text(
              subtitle!,
              style: const TextStyle(color: Colors.white70, fontSize: 14),
            ),
          ),
        ],
        const SizedBox(height: 20),
        Expanded(
          child: FadeInUp(
            delay: titleDelay + subtitleDelay + childDelay,
            duration: AnimConst.slow,
            curve: AnimConst.entrance,
            child: child,
          ),
        ),
      ],
    );
  }
}

/// Applies a stagger animation to each child in a list.
/// Each child fades in and slides up with an increasing delay.
class StaggerColumn extends StatelessWidget {
  final List<Widget> children;
  final Duration staggerDelay;
  final Duration itemDuration;

  const StaggerColumn({
    required this.children,
    this.staggerDelay = AnimConst.staggerMedium,
    this.itemDuration = AnimConst.normal,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: List.generate(children.length, (index) {
        return children[index]
            .animate(
                delay: AnimConst.staggerForIndex(index, step: staggerDelay))
            .fadeIn(duration: itemDuration, curve: AnimConst.entrance)
            .slideY(
                begin: 0.2,
                end: 0,
                duration: itemDuration,
                curve: AnimConst.entrance);
      }),
    );
  }
}

/// A section header with animated entrance.
class AnimatedSectionTitle extends StatelessWidget {
  final String title;
  final Duration delay;

  const AnimatedSectionTitle({
    required this.title,
    this.delay = Duration.zero,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return FadeIn(
      delay: delay,
      duration: AnimConst.fast,
      curve: AnimConst.entrance,
      child: Text(
        title,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
