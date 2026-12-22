import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';

/// A ruler that slides under a fixed needle, like the zoom wheel of the iOS
/// camera. Drag or flick it: it glides with friction, ticks under the finger
/// and lands exactly on a whole size.
class SizeDial extends StatefulWidget {
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;
  final double pixelsPerUnit;

  const SizeDial({
    super.key,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
    this.pixelsPerUnit = 9,
  });

  @override
  State<SizeDial> createState() => _SizeDialState();
}

class _SizeDialState extends State<SizeDial>
    with SingleTickerProviderStateMixin {
  late final AnimationController _position = AnimationController.unbounded(
    vsync: this,
    value: widget.value,
  )..addListener(_onTick);

  bool _interacting = false;
  int _lastReported = 0;

  @override
  void initState() {
    super.initState();
    _lastReported = widget.value.round();
  }

  @override
  void didUpdateWidget(covariant SizeDial oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_interacting && widget.value.round() != _position.value.round()) {
      _lastReported = widget.value.round();
      _position.animateWith(
        SpringSimulation(AppMotion.surface, _position.value, widget.value, 0),
      );
    }
  }

  void _onTick() {
    if (!_interacting) return;
    final rounded = _position.value.round().clamp(
      widget.min.round(),
      widget.max.round(),
    );
    if (rounded != _lastReported) {
      _lastReported = rounded;
      HapticFeedback.selectionClick();
      widget.onChanged(rounded.toDouble());
    }
  }

  void _settle() {
    final target = _position.value.roundToDouble().clamp(
      widget.min,
      widget.max,
    );
    _position
        .animateWith(
          SpringSimulation(AppMotion.snappy, _position.value, target, 0),
        )
        .whenComplete(() {
          _interacting = false;
          widget.onChanged(target);
        });
  }

  @override
  void dispose() {
    _position.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    final sign = isRtl ? -1.0 : 1.0;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onHorizontalDragStart: (_) {
        _interacting = true;
        _position.stop();
      },
      onHorizontalDragUpdate: (d) {
        _position.value =
            (_position.value - sign * d.delta.dx / widget.pixelsPerUnit).clamp(
              widget.min,
              widget.max,
            );
      },
      onHorizontalDragEnd: (d) {
        final velocity =
            -sign * d.velocity.pixelsPerSecond.dx / widget.pixelsPerUnit;
        if (velocity.abs() < 20) {
          _settle();
          return;
        }
        _position
            .animateWith(
              BoundedFrictionSimulation(
                0.12,
                _position.value,
                velocity,
                widget.min,
                widget.max,
              ),
            )
            .whenComplete(_settle);
      },
      child: SizedBox(
        height: 64,
        child: ShaderMask(
          blendMode: BlendMode.dstIn,
          shaderCallback: (rect) => const LinearGradient(
            colors: [
              Colors.transparent,
              Colors.black,
              Colors.black,
              Colors.transparent,
            ],
            stops: [0, 0.22, 0.78, 1],
          ).createShader(rect),
          child: AnimatedBuilder(
            animation: _position,
            builder: (context, _) => CustomPaint(
              size: Size.infinite,
              painter: _RulerPainter(
                position: _position.value,
                pixelsPerUnit: widget.pixelsPerUnit,
                min: widget.min,
                max: widget.max,
                sign: sign,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _RulerPainter extends CustomPainter {
  final double position;
  final double pixelsPerUnit;
  final double min;
  final double max;
  final double sign;

  _RulerPainter({
    required this.position,
    required this.pixelsPerUnit,
    required this.min,
    required this.max,
    required this.sign,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;
    final halfUnits = (size.width / 2) / pixelsPerUnit + 2;
    final first = (position - halfUnits).floor().clamp(
      min.toInt(),
      max.toInt(),
    );
    final last = (position + halfUnits).ceil().clamp(min.toInt(), max.toInt());

    final tick = Paint()
      ..strokeCap = StrokeCap.round
      ..strokeWidth = 1.4;

    for (var unit = first; unit <= last; unit++) {
      final x = centerX + sign * (unit - position) * pixelsPerUnit;
      final distance = ((unit - position).abs() / 6).clamp(0.0, 1.0);
      final isMajor = unit % 10 == 0;
      final isMid = unit % 5 == 0;
      final height = isMajor ? 22.0 : (isMid ? 14.0 : 8.0);

      tick.color = Color.lerp(
        AppColorsTheme.ink,
        AppColorsTheme.inkMuted,
        distance,
      )!;
      tick.strokeWidth = isMajor ? 2 : 1.4;
      canvas.drawLine(
        Offset(x, 30 - height / 2),
        Offset(x, 30 + height / 2),
        tick,
      );

      if (isMajor) {
        final painter = TextPainter(
          text: TextSpan(
            text: '$unit',
            style: const TextStyle(
              fontFamily: AppFonts.iBMPlexSansArabic,
              fontSize: 10,
              color: AppColorsTheme.inkMuted,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        painter.paint(canvas, Offset(x - painter.width / 2, 46));
      }
    }

    /// Needle
    final needle = Paint()
      ..color = AppColorsTheme.clay
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(centerX, 10), Offset(centerX, 50), needle);
    canvas.drawCircle(
      Offset(centerX, 8),
      4,
      Paint()..color = AppColorsTheme.clay,
    );
  }

  @override
  bool shouldRepaint(covariant _RulerPainter oldDelegate) =>
      oldDelegate.position != position || oldDelegate.sign != sign;
}
