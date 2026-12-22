import 'package:flutter/animation.dart';

/// Motion language of the app.
///
/// Every animation in the app takes its timing from here, so the whole app
/// moves with one personality: quick to start, long and soft to settle,
/// like the iOS apps it is inspired by.
abstract class AppMotion {
  /// region Durations
  static const Duration instant = Duration(milliseconds: 120);
  static const Duration quick = Duration(milliseconds: 220);
  static const Duration medium = Duration(milliseconds: 380);
  static const Duration slow = Duration(milliseconds: 560);
  static const Duration slower = Duration(milliseconds: 720);
  static const Duration tide = Duration(milliseconds: 950);
  static const Duration burst = Duration(milliseconds: 1300);
  static const Duration page = Duration(milliseconds: 640);
  static const Duration pageReverse = Duration(milliseconds: 480);

  /// region Curves
  /// Starts fast, settles slowly (iOS "emphasized" feel).
  static const Curve emphasized = Cubic(0.16, 1, 0.3, 1);

  /// Gentle in and out for cross fades.
  static const Curve soft = Cubic(0.4, 0, 0.2, 1);

  /// Small overshoot for things that "land".
  static const Curve land = Cubic(0.34, 1.36, 0.64, 1);

  /// Fast exit.
  static const Curve exit = Cubic(0.4, 0, 1, 1);

  /// region Springs
  /// Snappy spring used for presses and snaps.
  static const SpringDescription snappy = SpringDescription(
    mass: 1,
    stiffness: 420,
    damping: 28,
  );

  /// Bouncy spring used for the weight lens and odometer.
  static const SpringDescription bouncy = SpringDescription(
    mass: 1,
    stiffness: 260,
    damping: 18,
  );

  /// Soft spring used for big surfaces like the dock.
  static const SpringDescription surface = SpringDescription(
    mass: 1,
    stiffness: 180,
    damping: 24,
  );

  /// region Stagger
  static const int staggerStepMs = 45;
}
