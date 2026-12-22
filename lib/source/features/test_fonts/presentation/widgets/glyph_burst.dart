import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';

/// Celebrates a freshly uploaded font: letters written in the new font burst
/// out of the stage, spin, drift and fade, around a ring of ink.
class GlyphBurst extends StatefulWidget {
  /// Change this number to fire a burst
  final int token;
  final String? fontFamily;
  final FontWeight fontWeight;
  final Widget child;

  const GlyphBurst({
    super.key,
    required this.token,
    required this.fontFamily,
    required this.fontWeight,
    required this.child,
  });

  @override
  State<GlyphBurst> createState() => _GlyphBurstState();
}

class _Particle {
  final String glyph;
  final double angle;
  final double distance;
  final double spin;
  final double size;
  final Color color;

  _Particle(
    this.glyph,
    this.angle,
    this.distance,
    this.spin,
    this.size,
    this.color,
  );
}

class _GlyphBurstState extends State<GlyphBurst>
    with SingleTickerProviderStateMixin {
  static const String _glyphs = 'أبجدهوزحطيكلمنAaBbGgRrQq&?٣٧';

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.burst,
  );
  List<_Particle> _particles = const [];

  @override
  void didUpdateWidget(covariant GlyphBurst oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.token != oldWidget.token && widget.token > 0) {
      final random = math.Random(widget.token);
      final glyphs = _glyphs.runes.map(String.fromCharCode).toList();
      _particles = List.generate(18, (i) {
        return _Particle(
          glyphs[random.nextInt(glyphs.length)],
          (i / 18) * math.pi * 2 + random.nextDouble() * 0.4,
          90 + random.nextDouble() * 150,
          (random.nextDouble() - 0.5) * 2.4,
          22 + random.nextDouble() * 26,
          i.isEven ? AppColorsTheme.clay : AppColorsTheme.ink,
        );
      });
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.passthrough,
      children: [
        widget.child,
        Positioned.fill(
          child: IgnorePointer(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (context, _) {
                final t = _controller.value;
                if (t == 0 || t == 1) return const SizedBox.shrink();
                return LayoutBuilder(
                  builder: (context, constraints) {
                    final center = Offset(
                      constraints.maxWidth / 2,
                      constraints.maxHeight / 2,
                    );
                    final travel = AppMotion.emphasized.transform(t);
                    final fade = (1 - t * t).clamp(0.0, 1.0);

                    return Stack(
                      children: [
                        /// Ring of ink
                        Positioned.fill(
                          child: CustomPaint(
                            painter: _RingPainter(center: center, t: t),
                          ),
                        ),

                        /// Flying letters
                        for (final p in _particles)
                          Positioned(
                            left:
                                center.dx +
                                math.cos(p.angle) * p.distance * travel -
                                p.size / 2,
                            top:
                                center.dy +
                                math.sin(p.angle) * p.distance * travel -
                                p.size / 2 -
                                30 * t * t,
                            child: Opacity(
                              opacity: fade,
                              child: Transform.rotate(
                                angle: p.spin * travel,
                                child: Transform.scale(
                                  scale: 0.4 + 0.9 * travel,
                                  child: Text(
                                    p.glyph,
                                    style: TextStyle(
                                      fontFamily: widget.fontFamily,
                                      fontWeight: widget.fontWeight,
                                      fontSize: p.size,
                                      color: p.color,
                                      height: 1,
                                    ),
                                  ),
                                ),
                              ),
                            ),
                          ),
                      ],
                    );
                  },
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}

class _RingPainter extends CustomPainter {
  final Offset center;
  final double t;

  _RingPainter({required this.center, required this.t});

  @override
  void paint(Canvas canvas, Size size) {
    final r = Curves.easeOutCubic.transform(t) * size.longestSide * 0.55;
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 10 * (1 - t) + 1
      ..color = AppColorsTheme.clay.withValues(alpha: 0.35 * (1 - t));
    canvas.drawCircle(center, r, paint);
  }

  @override
  bool shouldRepaint(covariant _RingPainter oldDelegate) => oldDelegate.t != t;
}
