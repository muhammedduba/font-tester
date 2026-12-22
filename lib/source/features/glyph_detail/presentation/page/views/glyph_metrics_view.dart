import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';

/// The glyph drawn large on a card, with ascent, baseline and descent lines
/// that draw themselves in one after another, and the advance width marked
/// by two hairlines. Changing weight redraws them.
class GlyphMetricsView extends StatefulWidget {
  final String glyph;
  final TextStyle style;

  const GlyphMetricsView({super.key, required this.glyph, required this.style});

  @override
  State<GlyphMetricsView> createState() => _GlyphMetricsViewState();
}

class _GlyphMetricsViewState extends State<GlyphMetricsView>
    with SingleTickerProviderStateMixin {
  late final AnimationController _draw = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1100),
  )..forward();

  @override
  void didUpdateWidget(covariant GlyphMetricsView oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.style.fontWeight != widget.style.fontWeight ||
        oldWidget.style.fontFamily != widget.style.fontFamily) {
      _draw.forward(from: 0.35);
    }
  }

  @override
  void dispose() {
    _draw.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColorsTheme.paperCard,
      borderRadius: BorderRadius.circular(28),
      clipBehavior: Clip.antiAlias,
      child: Container(
        height: 320,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(28),
          border: Border.all(color: AppColorsTheme.inkLine),
        ),
        child: AnimatedBuilder(
          animation: _draw,
          builder: (context, _) => CustomPaint(
            painter: _MetricsPainter(
              glyph: widget.glyph,
              style: widget.style.copyWith(fontSize: 170, height: 1.25),
              progress: _draw.value,
              ascentLabel: AppStrings.ascent.tr(),
              baselineLabel: AppStrings.baseline.tr(),
              descentLabel: AppStrings.descent.tr(),
            ),
          ),
        ),
      ),
    );
  }
}

class _MetricsPainter extends CustomPainter {
  final String glyph;
  final TextStyle style;
  final double progress;
  final String ascentLabel;
  final String baselineLabel;
  final String descentLabel;

  _MetricsPainter({
    required this.glyph,
    required this.style,
    required this.progress,
    required this.ascentLabel,
    required this.baselineLabel,
    required this.descentLabel,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final glyphPainter = TextPainter(
      text: TextSpan(text: glyph, style: style),
      textDirection: detectTextDirection(glyph),
    )..layout();

    final metrics = glyphPainter.computeLineMetrics();
    if (metrics.isEmpty) return;
    final line = metrics.first;

    /// Shrink very wide glyphs to fit
    final maxWidth = size.width - 48;
    final scale = glyphPainter.width > maxWidth
        ? maxWidth / glyphPainter.width
        : 1.0;

    canvas.save();
    canvas.translate(size.width / 2, size.height / 2);
    canvas.scale(scale);
    canvas.translate(-glyphPainter.width / 2, -glyphPainter.height / 2);

    final baselineY = line.baseline;
    final ascentY = baselineY - line.ascent;
    final descentY = baselineY + line.descent;

    final left = -size.width / scale;
    final right = size.width / scale;

    void drawLine(double y, double delay, Color color, String label) {
      final p = Interval(
        delay,
        (delay + 0.45).clamp(0, 1),
        curve: AppMotion.emphasized,
      ).transform(progress);
      if (p <= 0) return;
      final paint = Paint()
        ..color = color
        ..strokeWidth = 1.4 / scale;
      final end = left + (right - left) * p;
      canvas.drawLine(Offset(left, y), Offset(end, y), paint);

      if (p > 0.8) {
        final labelPainter = TextPainter(
          text: TextSpan(
            text: label,
            style: TextStyle(
              fontFamily: AppFonts.iBMPlexSansArabic,
              fontSize: 10.5 / scale,
              color: color.withValues(alpha: (p - 0.8) * 5),
              fontWeight: FontWeight.w600,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();
        final x =
            glyphPainter.width / 2 +
            (size.width / 2 - 14) / scale -
            labelPainter.width;
        labelPainter.paint(
          canvas,
          Offset(x, y - labelPainter.height - 2 / scale),
        );
      }
    }

    drawLine(ascentY, 0.0, AppColorsTheme.moss, ascentLabel);
    drawLine(baselineY, 0.12, AppColorsTheme.clay, baselineLabel);
    drawLine(descentY, 0.24, const Color(0xFF2E5E8C), descentLabel);

    /// Advance width hairlines
    final widthP = const Interval(
      0.35,
      0.8,
      curve: AppMotion.emphasized,
    ).transform(progress);
    if (widthP > 0) {
      final hair = Paint()
        ..color = AppColorsTheme.inkMuted.withValues(alpha: 0.6 * widthP)
        ..strokeWidth = 1 / scale;
      final top = ascentY - 10;
      final bottom = top + (descentY + 10 - top) * widthP;
      canvas.drawLine(Offset(0, top), Offset(0, bottom), hair);
      canvas.drawLine(
        Offset(glyphPainter.width, top),
        Offset(glyphPainter.width, bottom),
        hair,
      );
    }

    /// Glyph rises into place
    final glyphP = const Interval(
      0.0,
      0.6,
      curve: AppMotion.emphasized,
    ).transform(progress);
    canvas.save();
    canvas.translate(0, 24 * (1 - glyphP));
    glyphPainter.paint(canvas, Offset.zero);
    canvas.restore();

    canvas.restore();
  }

  @override
  bool shouldRepaint(covariant _MetricsPainter oldDelegate) =>
      oldDelegate.progress != progress ||
      oldDelegate.glyph != glyph ||
      oldDelegate.style != style;
}
