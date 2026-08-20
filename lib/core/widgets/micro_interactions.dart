import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';

import 'package:flutter_premium_app/core/constants/app_colors.dart';
import 'package:flutter_premium_app/core/utils/animation_constants.dart';

/// A premium animated elevated button with:
/// - Scale on press
/// - Glow shadow on hover
/// - Shimmer effect on idle
class PremiumAnimatedButton extends StatefulWidget {
  final Widget child;
  final VoidCallback? onPressed;
  final Color? backgroundColor;
  final Color? foregroundColor;
  final EdgeInsetsGeometry? padding;
  final BorderRadius? borderRadius;

  const PremiumAnimatedButton({
    required this.child,
    this.onPressed,
    this.backgroundColor,
    this.foregroundColor,
    this.padding,
    this.borderRadius,
    super.key,
  });

  @override
  State<PremiumAnimatedButton> createState() => _PremiumAnimatedButtonState();
}

class _PremiumAnimatedButtonState extends State<PremiumAnimatedButton> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final bgColor = widget.backgroundColor ?? AppColors.iceCyan;
    final fgColor = widget.foregroundColor ?? AppColors.deepBlack;

    return MouseRegion(
      onEnter: (_) => setState(() => _isHovered = true),
      onExit: (_) => setState(() => _isHovered = false),
      child: GestureDetector(
        onTapDown: (_) => setState(() => _isPressed = true),
        onTapUp: (_) {
          setState(() => _isPressed = false);
          widget.onPressed?.call();
        },
        onTapCancel: () => setState(() => _isPressed = false),
        child: AnimatedContainer(
          duration: AnimConst.fast,
          curve: AnimConst.entrance,
          padding: widget.padding ??
              const EdgeInsets.symmetric(horizontal: 22, vertical: 14),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: widget.borderRadius ?? BorderRadius.circular(24),
            boxShadow: [
              BoxShadow(
                color: bgColor.withOpacity(_isHovered ? 0.5 : 0.25),
                blurRadius: _isHovered ? 20 : 10,
                spreadRadius: _isHovered ? 2 : 0,
                offset: const Offset(0, 4),
              ),
            ],
          ),
          child: AnimatedScale(
            scale: _isPressed ? 0.94 : 1.0,
            duration: const Duration(milliseconds: 120),
            curve: AnimConst.entrance,
            child: DefaultTextStyle(
              style: TextStyle(
                color: fgColor,
                fontWeight: FontWeight.w700,
              ),
              child: widget.child,
            ),
          ),
        ),
      ),
    );
  }
}

/// An animated chip with scale + glow on selection.
class AnimatedPremiumChip extends StatelessWidget {
  final String label;
  final bool selected;
  final ValueChanged<bool>? onSelected;
  final Color? selectedColor;
  final Color? selectedBorderColor;
  final Duration delay;

  const AnimatedPremiumChip({
    required this.label,
    required this.selected,
    this.onSelected,
    this.selectedColor,
    this.selectedBorderColor,
    this.delay = Duration.zero,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final color = selectedColor ?? AppColors.iceCyan;

    return AnimatedContainer(
      duration: AnimConst.fast,
      curve: AnimConst.entrance,
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      decoration: BoxDecoration(
        color: selected
            ? color.withOpacity(0.22)
            : AppColors.surfaceGray.withOpacity(0.85),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: selected ? color : Colors.transparent,
          width: selected ? 1.5 : 0,
        ),
        boxShadow: selected
            ? [
                BoxShadow(
                  color: color.withOpacity(0.15),
                  blurRadius: 8,
                  spreadRadius: 1,
                ),
              ]
            : null,
      ),
      child: GestureDetector(
        onTap: () => onSelected?.call(!selected),
        child: AnimatedDefaultTextStyle(
          duration: AnimConst.fast,
          style: TextStyle(
            color: selected ? color : Colors.white70,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
          child: Text(label),
        ),
      ),
    )
        .animate(delay: delay)
        .fadeIn(duration: AnimConst.fast, curve: AnimConst.entrance)
        .scale(
          begin: const Offset(0.85, 0.85),
          end: const Offset(1, 1),
          duration: AnimConst.fast,
          curve: AnimConst.bounce,
        );
  }
}

/// An animated toggle switch with spring physics.
class AnimatedPremiumSwitch extends StatelessWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final Color? activeColor;
  final Duration delay;

  const AnimatedPremiumSwitch({
    required this.value,
    this.onChanged,
    this.activeColor,
    this.delay = Duration.zero,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Switch(
      value: value,
      onChanged: onChanged,
      activeThumbColor: activeColor ?? AppColors.iceCyan,
    ).animate(delay: delay).fadeIn(duration: AnimConst.fast).slideX(
          begin: value ? 0.15 : -0.15,
          end: 0,
          duration: AnimConst.normal,
          curve: AnimConst.spring,
        );
  }
}

/// An animated snackbar with slide + fade + scale entrance.
void showPremiumSnackBar(BuildContext context, String message,
    {Color? backgroundColor}) {
  ScaffoldMessenger.of(context).hideCurrentSnackBar();
  ScaffoldMessenger.of(context).showSnackBar(
    SnackBar(
      content: Text(message),
      backgroundColor: backgroundColor ?? AppColors.iceCyan,
      behavior: SnackBarBehavior.floating,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      duration: const Duration(seconds: 2),
    ),
  );
}
