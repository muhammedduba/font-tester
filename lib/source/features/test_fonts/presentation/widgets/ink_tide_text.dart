import 'dart:math' as math;
import 'dart:ui' show lerpDouble;

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';

/// Preview text that changes like a tide of ink.
///
/// When the font, weight or slant changes, a wave runs through the words in
/// reading order: each word lights up in [tideColor] as the wave passes,
/// switches to the new style at the crest and settles back into its colour.
/// When the text itself changes, the same wave "develops" the new words out of
/// the paper. Size and colours never jump: they glide to their new values.
class InkTideText extends StatefulWidget {
  final String text;
  final TextStyle style;
  final Color tideColor;

  /// Skip gliding for size (used while pinching, so the text follows fingers)
  final bool immediate;

  const InkTideText({
    super.key,
    required this.text,
    required this.style,
    required this.tideColor,
    this.immediate = false,
  });

  @override
  State<InkTideText> createState() => _InkTideTextState();
}

enum _TideMode { swap, reveal }

class _InkTideTextState extends State<InkTideText>
    with TickerProviderStateMixin {
  late final AnimationController _tide = AnimationController(
    vsync: this,
    duration: AppMotion.tide,
    value: 1,
  );
  late final AnimationController _glide = AnimationController(
    vsync: this,
    duration: AppMotion.slow,
    value: 1,
  );

  _TideMode _mode = _TideMode.swap;
  TextStyle? _oldDiscrete;

  late double _fromSize = widget.style.fontSize ?? 14;
  late double _toSize = _fromSize;
  late Color _fromColor = widget.style.color ?? Colors.black;
  late Color _toColor = _fromColor;

  static final RegExp _tokens = RegExp(r'\S+|\s+');

  @override
  void didUpdateWidget(covariant InkTideText oldWidget) {
    super.didUpdateWidget(oldWidget);
    final oldStyle = oldWidget.style;
    final newStyle = widget.style;

    /// Discrete changes start a tide
    final discreteChanged =
        oldStyle.fontFamily != newStyle.fontFamily ||
        oldStyle.fontWeight != newStyle.fontWeight ||
        oldStyle.fontStyle != newStyle.fontStyle;
    final textChanged = oldWidget.text != widget.text;

    if (textChanged) {
      _mode = _TideMode.reveal;
      _tide.forward(from: 0);
    } else if (discreteChanged) {
      _mode = _TideMode.swap;
      _oldDiscrete = oldStyle;
      _tide.forward(from: 0);
    }

    /// Continuous changes glide
    final sizeChanged = oldStyle.fontSize != newStyle.fontSize;
    final colorChanged = oldStyle.color != newStyle.color;
    if (sizeChanged || colorChanged) {
      final t = AppMotion.emphasized.transform(_glide.value);
      _fromSize = lerpDouble(_fromSize, _toSize, t)!;
      _fromColor = Color.lerp(_fromColor, _toColor, t)!;
      _toSize = newStyle.fontSize ?? _toSize;
      _toColor = newStyle.color ?? _toColor;
      if (widget.immediate) {
        _fromSize = _toSize;
        _glide.value = 1;
        if (colorChanged) _glide.forward(from: 0);
      } else {
        _glide.forward(from: 0);
      }
    }
  }

  @override
  void dispose() {
    _tide.dispose();
    _glide.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final direction = detectTextDirection(widget.text);

    return Directionality(
      textDirection: direction,
      child: AnimatedBuilder(
        animation: Listenable.merge([_tide, _glide]),
        builder: (context, _) {
          final g = AppMotion.emphasized.transform(_glide.value);
          final base = widget.style.copyWith(
            fontSize: lerpDouble(_fromSize, _toSize, g),
            color: Color.lerp(_fromColor, _toColor, g),
          );

          if (_tide.value >= 1) {
            return Text(widget.text, textAlign: TextAlign.start, style: base);
          }

          return Text.rich(
            TextSpan(children: _buildTideSpans(base)),
            textAlign: TextAlign.start,
            style: base,
          );
        },
      ),
    );
  }

  List<TextSpan> _buildTideSpans(TextStyle base) {
    final matches = _tokens.allMatches(widget.text).toList();
    final wordCount = matches
        .where((m) => m.group(0)!.trim().isNotEmpty)
        .length;
    final total = math.max(wordCount, 1);

    const band = 0.32;
    final t = Curves.easeInOutSine.transform(_tide.value);
    final front = t * (1 + band);

    final oldStyle = _oldDiscrete == null
        ? base
        : base.copyWith(
            fontFamily: _oldDiscrete!.fontFamily,
            fontWeight: _oldDiscrete!.fontWeight,
            fontStyle: _oldDiscrete!.fontStyle,
          );

    final baseColor = base.color ?? Colors.black;
    var wordIndex = 0;
    final spans = <TextSpan>[];

    for (final match in matches) {
      final token = match.group(0)!;
      if (token.trim().isEmpty) {
        spans.add(TextSpan(text: token));
        continue;
      }

      final position = wordIndex / total;
      final local = ((front - position) / band).clamp(0.0, 1.0);
      final crest = math.sin(local * math.pi);
      wordIndex++;

      if (_mode == _TideMode.reveal) {
        final ink = Color.lerp(baseColor, widget.tideColor, crest * 0.85)!;
        spans.add(
          TextSpan(
            text: token,
            style: TextStyle(color: ink.withValues(alpha: ink.a * local)),
          ),
        );
      } else {
        final style = local < 0.5 ? oldStyle : base;
        spans.add(
          TextSpan(
            text: token,
            style: style.copyWith(
              color: Color.lerp(baseColor, widget.tideColor, crest * 0.9),
            ),
          ),
        );
      }
    }
    return spans;
  }
}
