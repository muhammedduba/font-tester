import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';

/// A tappable surface that squishes under the finger and springs back.
///
/// The squish follows the press (it starts when the finger lands, not when it
/// lifts) and the release rides a real spring, so it feels physical instead of
/// a canned scale animation.
class AppSpringButtonLayout extends StatefulWidget {
  final Widget child;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final double pressedScale;
  final bool haptic;
  final HitTestBehavior behavior;

  const AppSpringButtonLayout({
    super.key,
    required this.child,
    this.onTap,
    this.onLongPress,
    this.pressedScale = 0.93,
    this.haptic = true,
    this.behavior = HitTestBehavior.opaque,
  });

  @override
  State<AppSpringButtonLayout> createState() => _AppSpringButtonLayoutState();
}

class _AppSpringButtonLayoutState extends State<AppSpringButtonLayout>
    with SingleTickerProviderStateMixin {
  /// 0 = resting, 1 = fully pressed
  late final AnimationController _controller = AnimationController.unbounded(
    vsync: this,
    value: 0,
  );

  void _press() {
    _controller.animateTo(
      1,
      duration: AppMotion.instant,
      curve: Curves.easeOut,
    );
  }

  void _release() {
    _controller.animateWith(
      SpringSimulation(AppMotion.bouncy, _controller.value, 0, -6),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final enabled = widget.onTap != null || widget.onLongPress != null;

    return GestureDetector(
      behavior: widget.behavior,
      onTapDown: enabled ? (_) => _press() : null,
      onTapUp: enabled ? (_) => _release() : null,
      onTapCancel: enabled ? _release : null,
      onLongPress: widget.onLongPress,
      onTap: enabled
          ? () {
              if (widget.haptic) HapticFeedback.selectionClick();
              widget.onTap?.call();
            }
          : null,
      child: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          final scale = 1 - (1 - widget.pressedScale) * _controller.value;
          return Transform.scale(scale: scale, child: child);
        },
        child: widget.child,
      ),
    );
  }
}
