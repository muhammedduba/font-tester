import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';

/// Entrance for a child that rises, un-blurs and fades in after a delay that
/// grows with [index], so lists arrive like a ripple instead of all at once.
class AppStaggerLayout extends StatefulWidget {
  final Widget child;
  final int index;
  final double rise;
  final Duration duration;
  final int stepMs;
  final bool blur;

  const AppStaggerLayout({
    super.key,
    required this.child,
    this.index = 0,
    this.rise = 18,
    this.duration = AppMotion.slow,
    this.stepMs = AppMotion.staggerStepMs,
    this.blur = true,
  });

  @override
  State<AppStaggerLayout> createState() => _AppStaggerLayoutState();
}

class _AppStaggerLayoutState extends State<AppStaggerLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: widget.duration,
  );

  @override
  void initState() {
    super.initState();
    final delay = Duration(milliseconds: widget.index * widget.stepMs);
    Future.delayed(delay, () {
      if (mounted) _controller.forward();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      child: widget.child,
      builder: (context, child) {
        final t = AppMotion.emphasized.transform(_controller.value);
        Widget result = Transform.translate(
          offset: Offset(0, widget.rise * (1 - t)),
          child: Opacity(opacity: t.clamp(0.0, 1.0), child: child),
        );
        if (widget.blur && t < 0.99) {
          final sigma = 6 * (1 - t);
          result = ImageFiltered(
            imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
            child: result,
          );
        }
        return result;
      },
    );
  }
}
