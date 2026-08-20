import 'package:flutter/material.dart';

import 'package:flutter_premium_app/core/constants/app_colors.dart';

/// A custom ripple ink splash with the app's iceCyan accent color.
///
/// Wrap any interactive widget with [PremiumRipple] to get a
/// branded ripple effect on tap.
class PremiumRipple extends StatelessWidget {
  final Widget child;
  final BorderRadius? borderRadius;
  final VoidCallback? onTap;
  final Color? rippleColor;
  final EdgeInsetsGeometry? padding;

  const PremiumRipple({
    required this.child,
    this.borderRadius,
    this.onTap,
    this.rippleColor,
    this.padding,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).splashFactory;
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        borderRadius: borderRadius ?? BorderRadius.circular(24),
        splashFactory: Theme.of(context).splashFactory,
        splashColor: (rippleColor ?? AppColors.iceCyan).withOpacity(0.2),
        highlightColor: (rippleColor ?? AppColors.iceCyan).withOpacity(0.1),
        customBorder: RoundedRectangleBorder(
          borderRadius: borderRadius ?? BorderRadius.circular(24),
        ),
        child: Padding(
          padding: padding ?? EdgeInsets.zero,
          child: child,
        ),
      ),
    );
  }
}

/// A circular ripple button with animated scale on press.
class PremiumRippleButton extends StatefulWidget {
  final IconData icon;
  final VoidCallback? onPressed;
  final double size;
  final Color? iconColor;
  final Color? splashColor;
  final Color? backgroundColor;

  const PremiumRippleButton({
    required this.icon,
    this.onPressed,
    this.size = 48,
    this.iconColor,
    this.splashColor,
    this.backgroundColor,
    super.key,
  });

  @override
  State<PremiumRippleButton> createState() => _PremiumRippleButtonState();
}

class _PremiumRippleButtonState extends State<PremiumRippleButton>
    with SingleTickerProviderStateMixin {
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTapDown: (_) => setState(() => _isPressed = true),
      onTapUp: (_) {
        setState(() => _isPressed = false);
        widget.onPressed?.call();
      },
      onTapCancel: () => setState(() => _isPressed = false),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 150),
        curve: Curves.easeOutCubic,
        width: widget.size,
        height: widget.size,
        decoration: BoxDecoration(
          color: widget.backgroundColor ?? Colors.transparent,
          shape: BoxShape.circle,
        ),
        child: AnimatedScale(
          scale: _isPressed ? 0.88 : 1.0,
          duration: const Duration(milliseconds: 150),
          curve: Curves.easeOutCubic,
          child: Icon(
            widget.icon,
            color: widget.iconColor ?? AppColors.iceCyan,
            size: widget.size * 0.55,
          ),
        ),
      ),
    );
  }
}
