import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';

/// Lets the user drag a page away from the leading edge, like the iOS back
/// swipe. While dragging, the page shrinks into a card with rounded corners;
/// let go past a third of the screen (or with a flick) and it leaves,
/// otherwise it springs back.
class AppSwipeDismissLayout extends StatefulWidget {
  final Widget child;
  final VoidCallback onDismiss;
  final double edgeWidth;

  const AppSwipeDismissLayout({
    super.key,
    required this.child,
    required this.onDismiss,
    this.edgeWidth = 32,
  });

  @override
  State<AppSwipeDismissLayout> createState() => _AppSwipeDismissLayoutState();
}

class _AppSwipeDismissLayoutState extends State<AppSwipeDismissLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _drag = AnimationController.unbounded(
    vsync: this,
  );
  bool _tracking = false;
  bool _dismissed = false;

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  bool _isRtl(BuildContext context) =>
      Directionality.of(context) == TextDirection.rtl;

  void _onStart(DragStartDetails details, double width) {
    final x = details.localPosition.dx;
    final fromEdge = _isRtl(context) ? width - x : x;
    _tracking = fromEdge <= widget.edgeWidth && !_dismissed;
    if (_tracking) _drag.stop();
  }

  void _onUpdate(DragUpdateDetails details, double width) {
    if (!_tracking) return;
    final dx = _isRtl(context) ? -details.delta.dx : details.delta.dx;
    _drag.value = (_drag.value + dx / width).clamp(0.0, 1.0);
  }

  void _onEnd(DragEndDetails details, double width) {
    if (!_tracking) return;
    _tracking = false;
    final velocity =
        (_isRtl(context) ? -1 : 1) * details.velocity.pixelsPerSecond.dx;
    final shouldDismiss = _drag.value > 0.33 || velocity > 700;

    if (shouldDismiss) {
      _dismissed = true;
      HapticFeedback.lightImpact();
      _drag
          .animateTo(1, duration: AppMotion.quick, curve: AppMotion.exit)
          .whenComplete(widget.onDismiss);
    } else {
      _drag.animateWith(
        SpringSimulation(AppMotion.snappy, _drag.value, 0, velocity / width),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.maxWidth;
        final direction = _isRtl(context) ? -1.0 : 1.0;

        return GestureDetector(
          behavior: HitTestBehavior.translucent,
          onHorizontalDragStart: (d) => _onStart(d, width),
          onHorizontalDragUpdate: (d) => _onUpdate(d, width),
          onHorizontalDragEnd: (d) => _onEnd(d, width),
          child: AnimatedBuilder(
            animation: _drag,
            child: widget.child,
            builder: (context, child) {
              final p = _drag.value.clamp(0.0, 1.0);
              if (p == 0) return child!;
              return Transform.translate(
                offset: Offset(direction * width * p, 0),
                child: Transform.scale(
                  scale: 1 - 0.08 * Curves.easeOut.transform(p),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(
                      36 * p.clamp(0, 0.4) / 0.4,
                    ),
                    child: child,
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}
