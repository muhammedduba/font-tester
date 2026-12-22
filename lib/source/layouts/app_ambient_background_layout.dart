import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';

/// Warm paper with two soft clouds of ink drifting very slowly behind the
/// content, so the screen feels alive even when nothing is moving.
class AppAmbientBackgroundLayout extends StatefulWidget {
  final Widget child;

  const AppAmbientBackgroundLayout({super.key, required this.child});

  @override
  State<AppAmbientBackgroundLayout> createState() =>
      _AppAmbientBackgroundLayoutState();
}

class _AppAmbientBackgroundLayoutState extends State<AppAmbientBackgroundLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drift = AnimationController(
    vsync: this,
    duration: const Duration(seconds: 24),
  )..repeat();

  @override
  void dispose() {
    _drift.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return ColoredBox(
      color: AppColorsTheme.paper,
      child: Stack(
        children: [
          Positioned.fill(
            child: RepaintBoundary(
              child: AnimatedBuilder(
                animation: _drift,
                builder: (context, _) {
                  final a = _drift.value * math.pi * 2;
                  return CustomPaint(painter: _CloudsPainter(angle: a));
                },
              ),
            ),
          ),
          widget.child,
        ],
      ),
    );
  }
}

class _CloudsPainter extends CustomPainter {
  final double angle;

  _CloudsPainter({required this.angle});

  void _cloud(Canvas canvas, Offset center, double radius, Color color) {
    final paint = Paint()
      ..shader = RadialGradient(
        colors: [color, color.withValues(alpha: 0)],
      ).createShader(Rect.fromCircle(center: center, radius: radius));
    canvas.drawCircle(center, radius, paint);
  }

  @override
  void paint(Canvas canvas, Size size) {
    final r = size.shortestSide;
    _cloud(
      canvas,
      Offset(
        size.width * (0.85 + 0.08 * math.cos(angle)),
        size.height * (0.12 + 0.05 * math.sin(angle)),
      ),
      r * 0.75,
      AppColorsTheme.clay.withValues(alpha: 0.13),
    );
    _cloud(
      canvas,
      Offset(
        size.width * (0.1 + 0.08 * math.sin(angle)),
        size.height * (0.75 + 0.06 * math.cos(angle)),
      ),
      r * 0.8,
      AppColorsTheme.moss.withValues(alpha: 0.10),
    );
  }

  @override
  bool shouldRepaint(covariant _CloudsPainter oldDelegate) =>
      oldDelegate.angle != angle;
}
