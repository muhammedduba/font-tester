import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';

/// A number whose digits roll like an odometer: up when the value grows,
/// down when it shrinks, each digit on its own.
class RollingNumber extends StatefulWidget {
  final int value;
  final TextStyle style;

  const RollingNumber({super.key, required this.value, required this.style});

  @override
  State<RollingNumber> createState() => _RollingNumberState();
}

class _RollingNumberState extends State<RollingNumber> {
  bool _up = true;

  @override
  void didUpdateWidget(covariant RollingNumber oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.value != widget.value) {
      _up = widget.value > oldWidget.value;
    }
  }

  @override
  Widget build(BuildContext context) {
    final digits = widget.value.toString().split('');
    final style = widget.style.copyWith(
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Directionality(
      textDirection: TextDirection.ltr,
      child: ClipRect(
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < digits.length; i++)
              AnimatedSwitcher(
                duration: AppMotion.medium,
                switchInCurve: AppMotion.emphasized,
                switchOutCurve: AppMotion.exit,
                transitionBuilder: (child, animation) {
                  final incoming =
                      child.key == ValueKey('${digits.length}-$i-${digits[i]}');
                  final begin = Offset(
                    0,
                    (_up ? 1 : -1) * (incoming ? 0.9 : -0.9),
                  );
                  return ClipRect(
                    child: SlideTransition(
                      position: Tween(
                        begin: begin,
                        end: Offset.zero,
                      ).animate(animation),
                      child: FadeTransition(opacity: animation, child: child),
                    ),
                  );
                },
                layoutBuilder: (current, previous) => Stack(
                  alignment: Alignment.center,
                  children: [...previous, if (current != null) current],
                ),
                child: Text(
                  digits[i],
                  key: ValueKey('${digits.length}-$i-${digits[i]}'),
                  style: style,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
