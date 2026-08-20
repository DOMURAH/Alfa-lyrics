import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/animation_constants.dart';

/// An animated version of [PremiumGlassCard] with:
/// - Hover scale effect (desktop)
/// - Tap scale feedback
/// - Entrance stagger animation
/// - Optional glow border on hover
class AnimatedGlassCard extends StatefulWidget {
  final Widget child;
  final double blur;
  final BorderRadius borderRadius;
  final Color color;
  final EdgeInsetsGeometry padding;
  final int index;
  final Duration staggerDelay;
  final Duration hoverDuration;
  final Duration tapDuration;
  final bool enableHover;
  final bool enableEntrance;
  final bool enableTap;
  final VoidCallback? onTap;
  final Color? hoverBorderColor;
  final Color? tapBorderColor;

  const AnimatedGlassCard({
    required this.child,
    this.blur = 16,
    this.borderRadius = const BorderRadius.all(Radius.circular(24)),
    this.color = const Color.fromRGBO(255, 255, 255, 0.12),
    this.padding = const EdgeInsets.all(16),
    this.index = 0,
    this.staggerDelay = AnimConst.staggerMedium,
    this.hoverDuration = AnimConst.fast,
    this.tapDuration = AnimConst.fast,
    this.enableHover = true,
    this.enableEntrance = true,
    this.enableTap = true,
    this.onTap,
    this.hoverBorderColor,
    this.tapBorderColor,
    super.key,
  });

  @override
  State<AnimatedGlassCard> createState() => _AnimatedGlassCardState();
}

class _AnimatedGlassCardState extends State<AnimatedGlassCard>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    Widget card = ClipRRect(
      borderRadius: widget.borderRadius,
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: widget.blur, sigmaY: widget.blur),
        child: AnimatedContainer(
          duration: widget.hoverDuration,
          curve: AnimConst.entrance,
          width: double.infinity,
          padding: widget.padding,
          decoration: BoxDecoration(
            color: widget.color,
            borderRadius: widget.borderRadius,
            border: Border.all(
              color: _isPressed
                  ? (widget.tapBorderColor ?? AppColors.iceCyan)
                      .withOpacity(0.4)
                  : _isHovered
                      ? (widget.hoverBorderColor ?? AppColors.iceCyan)
                          .withOpacity(0.25)
                      : Colors.white.withOpacity(0.08),
            ),
            boxShadow: _isHovered
                ? [
                    BoxShadow(
                      color: AppColors.iceCyan.withOpacity(0.08),
                      blurRadius: 20,
                      spreadRadius: 2,
                    ),
                  ]
                : null,
          ),
          child: widget.child,
        ),
      ),
    );

    // Apply scale based on hover / press state
    final scale = _isPressed
        ? AnimConst.scaleMedium
        : _isHovered
            ? 1.02
            : 1.0;

    card = AnimatedScale(
      scale: scale,
      duration: widget.tapDuration,
      curve: AnimConst.entrance,
      alignment: Alignment.center,
      child: card,
    );

    // Entrance animation (stagger)
    if (widget.enableEntrance) {
      card = card
          .animate(
            delay: AnimConst.staggerForIndex(widget.index,
                step: widget.staggerDelay),
          )
          .fadeIn(duration: AnimConst.normal, curve: AnimConst.entrance)
          .slideY(
            begin: 0.15,
            end: 0,
            duration: AnimConst.normal,
            curve: AnimConst.entrance,
          )
          .scale(
            begin: const Offset(0.95, 0.95),
            end: const Offset(1, 1),
            duration: AnimConst.normal,
            curve: AnimConst.bounce,
          );
    }

    // Wrap with interactive gesture detectors
    return MouseRegion(
      onEnter:
          widget.enableHover ? (_) => setState(() => _isHovered = true) : null,
      onExit:
          widget.enableHover ? (_) => setState(() => _isHovered = false) : null,
      child: GestureDetector(
        onTapDown:
            widget.enableTap ? (_) => setState(() => _isPressed = true) : null,
        onTapUp:
            widget.enableTap ? (_) => setState(() => _isPressed = false) : null,
        onTapCancel:
            widget.enableTap ? () => setState(() => _isPressed = false) : null,
        onTap: widget.onTap,
        child: card,
      ),
    );
  }
}
