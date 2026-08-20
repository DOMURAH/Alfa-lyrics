import 'package:flutter/material.dart';

/// Centralized animation constants for the entire application.
/// All durations, curves, and delays are defined here for consistency.
class AnimConst {
  AnimConst._();

  // ─── Durations ────────────────────────────────────────────────────
  static const Duration instant = Duration(milliseconds: 100);
  static const Duration fast = Duration(milliseconds: 200);
  static const Duration normal = Duration(milliseconds: 350);
  static const Duration slow = Duration(milliseconds: 500);
  static const Duration cinematic = Duration(milliseconds: 700);
  static const Duration pageTransition = Duration(milliseconds: 550);

  // ─── Stagger delays ────────────────────────────────────────────────
  static const Duration staggerSmall = Duration(milliseconds: 60);
  static const Duration staggerMedium = Duration(milliseconds: 100);
  static const Duration staggerLarge = Duration(milliseconds: 150);

  // ─── Curves ────────────────────────────────────────────────────────
  static const Curve entrance = Curves.easeOutCubic;
  static const Curve exit = Curves.easeInCubic;
  static const Curve bounce = Curves.easeOutBack;
  static const Curve smooth = Curves.easeInOutCubic;
  static const Curve spring = Curves.elasticOut;
  static const Curve decel = Curves.decelerate;
  static const Curve snap = Curves.easeOutQuart;

  // ─── Scale ranges ─────────────────────────────────────────────────
  static const double scaleSmall = 0.92;
  static const double scaleMedium = 0.95;
  static const double scaleLarge = 0.97;

  // ─── Slide offsets ─────────────────────────────────────────────────
  static const Offset slideUp = Offset(0, 0.15);
  static const Offset slideDown = Offset(0, -0.15);
  static const Offset slideRight = Offset(-0.15, 0);
  static const Offset slideLeft = Offset(0.15, 0);

  // ─── Blur values ───────────────────────────────────────────────────
  static const double blurNone = 0.0;
  static const double blurSubtle = 4.0;
  static const double blurMedium = 10.0;
  static const double blurHeavy = 20.0;

  // ─── Helper: multiply duration by speed factor ────────────────────
  static Duration dur(Duration base, {double speed = 1.0}) =>
      Duration(milliseconds: (base.inMilliseconds / speed).round());

  // ─── Helper: stagger delay for index ──────────────────────────────
  static Duration staggerForIndex(int index, {Duration step = staggerMedium}) =>
      Duration(milliseconds: step.inMilliseconds * index.clamp(0, 20));

  // ─── Helper: page transition offset based on direction ─────────────
  static Offset pageSlideOffset(bool isForward) =>
      isForward ? slideRight : slideLeft;
}
