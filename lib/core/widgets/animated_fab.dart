import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/animation_constants.dart';

/// An animated Floating Action Button with:
/// - Entrance animation (fade + scale + slide)
/// - Morphing icon animation on hover
/// - Shadow glow effect
/// - Spring physics on tap
class AnimatedFab extends StatefulWidget {
  final IconData icon;
  final String? label;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;

  const AnimatedFab({
    required this.icon,
    this.label,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    super.key,
  });

  @override
  State<AnimatedFab> createState() => _AnimatedFabState();
}

class _AnimatedFabState extends State<AnimatedFab>
    with SingleTickerProviderStateMixin {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.backgroundColor ?? AppColors.iceCyan;
    final fgColor = widget.foregroundColor ?? AppColors.deepBlack;

    // 1. On extrait l'icône animée pour ne pas la répéter
    Widget animatedIcon = AnimatedSwitcher(
      duration: AnimConst.fast,
      transitionBuilder: (child, animation) {
        return ScaleTransition(
          scale: Tween(begin: 0.5, end: 1.0).animate(
            CurvedAnimation(parent: animation, curve: AnimConst.bounce),
          ),
          child: FadeTransition(
            opacity: animation,
            child: child,
          ),
        );
      },
      child: Icon(
        widget.icon,
        color: fgColor,
        size: 28,
        key: ValueKey(widget.icon),
      ),
    );

    // 2. On choisit le bon type de FAB selon la présence du label
    Widget fabButton = widget.label != null
        ? FloatingActionButton.extended(
            onPressed: _isPressed ? null : widget.onPressed,
            backgroundColor: bgColor,
            elevation: 0,
            icon: animatedIcon,
            label: Text(
              widget.label!,
              style: TextStyle(
                color: fgColor,
                fontWeight: FontWeight.w700,
              ),
            ),
          )
        : FloatingActionButton(
            onPressed: _isPressed ? null : widget.onPressed,
            backgroundColor: bgColor,
            elevation: 0,
            child: animatedIcon,
          );

    // 3. On applique la décoration avec BorderRadius au lieu de BoxShape
    Widget fab = Container(
      decoration: BoxDecoration(
        // BorderRadius.circular(100) s'adapte parfaitement aux cercles ET aux pilules (extended)
        borderRadius: BorderRadius.circular(100),
        boxShadow: [
          BoxShadow(
            color: bgColor.withOpacity(_isHovered ? 0.6 : 0.4),
            blurRadius: _isHovered ? 24 : 12,
            spreadRadius: _isHovered ? 4 : 2,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: fabButton,
    );

    // Entrance animation
    fab = fab
        .animate()
        .fadeIn(
          duration: AnimConst.slow,
          delay: const Duration(milliseconds: 400),
          curve: AnimConst.entrance,
        )
        .slideY(
          begin: 0.3,
          end: 0,
          duration: AnimConst.slow,
          delay: const Duration(milliseconds: 400),
          curve: AnimConst.bounce,
        )
        .scale(
          begin: const Offset(0, 0),
          end: const Offset(1, 1),
          duration: AnimConst.normal,
          delay: const Duration(milliseconds: 400),
          curve: AnimConst.spring,
        );

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) => setState(() => _isPressed = false),
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedScale(
          scale: _isPressed ? 0.92 : 1.0,
          duration: AnimConst.fast,
          curve: AnimConst.entrance,
          child: fab,
        ),
      ),
    );
  }
}
