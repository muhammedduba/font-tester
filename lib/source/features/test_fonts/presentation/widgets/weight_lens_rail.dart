import 'package:flutter/material.dart';
import 'package:flutter/physics.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';

/// A row of nine glyphs, one per weight (100 to 900), with a liquid magnifying
/// lens resting on the chosen one.
///
/// Drag the lens: it stretches with your speed, magnifies the weight under it
/// and ticks as it crosses each one. Let go and it springs onto the nearest
/// weight the font really has. Weights the font lacks are faded.
class WeightLensRail extends StatefulWidget {
  final FontWeight selected;
  final List<FontWeight> available;
  final String? Function(FontWeight weight) familyFor;
  final String glyph;
  final ValueChanged<FontWeight> onChanged;

  const WeightLensRail({
    super.key,
    required this.selected,
    required this.available,
    required this.familyFor,
    required this.onChanged,
    this.glyph = 'ع',
  });

  @override
  State<WeightLensRail> createState() => _WeightLensRailState();
}

class _WeightLensRailState extends State<WeightLensRail>
    with SingleTickerProviderStateMixin {
  static const List<FontWeight> _all = FontWeight.values;

  /// Lens position measured in cells (0 = centre of the first cell)
  late final AnimationController _lens = AnimationController.unbounded(
    vsync: this,
    value: _indexOf(widget.selected).toDouble(),
  );

  bool _dragging = false;
  double _dragVelocity = 0;
  int _hovered = 0;

  int _indexOf(FontWeight w) => _all.indexOf(w).clamp(0, 8);

  bool _isAvailable(int index) => widget.available.contains(_all[index]);

  int _nearestAvailable(double position) {
    var best = _indexOf(widget.selected);
    var bestDiff = double.infinity;
    for (var i = 0; i < _all.length; i++) {
      if (!_isAvailable(i)) continue;
      final diff = (i - position).abs();
      if (diff < bestDiff) {
        bestDiff = diff;
        best = i;
      }
    }
    return best;
  }

  @override
  void initState() {
    super.initState();
    _hovered = _indexOf(widget.selected);
  }

  @override
  void didUpdateWidget(covariant WeightLensRail oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!_dragging && oldWidget.selected != widget.selected) {
      _springTo(_indexOf(widget.selected), 0);
    }
  }

  void _springTo(int index, double velocity) {
    _hovered = index;
    _lens.animateWith(
      SpringSimulation(
        AppMotion.bouncy,
        _lens.value,
        index.toDouble(),
        velocity,
      ),
    );
  }

  void _dragTo(double localX, double cell) {
    final position = (localX / cell - 0.5).clamp(0.0, 8.0);
    _lens.value = position;
    final hovered = position.round();
    if (hovered != _hovered) {
      _hovered = hovered;
      if (_isAvailable(hovered)) {
        HapticFeedback.selectionClick();
        widget.onChanged(_all[hovered]);
      }
    }
  }

  void _release(double cell) {
    _dragging = false;
    final target = _nearestAvailable(_lens.value);
    final velocityCells = _dragVelocity / cell;
    _springTo(target, velocityCells);
    _dragVelocity = 0;
    if (_all[target] != widget.selected) {
      HapticFeedback.lightImpact();
      widget.onChanged(_all[target]);
    }
  }

  @override
  void dispose() {
    _lens.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Directionality(
      textDirection: TextDirection.ltr,
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / _all.length;
          final lensSize = (cell * 1.35).clamp(44.0, 66.0);

          return GestureDetector(
            behavior: HitTestBehavior.opaque,
            onHorizontalDragStart: (d) {
              _dragging = true;
              _lens.stop();
              _dragTo(d.localPosition.dx, cell);
            },
            onHorizontalDragUpdate: (d) {
              _dragVelocity = d.delta.dx * 60;
              _dragTo(d.localPosition.dx, cell);
            },
            onHorizontalDragEnd: (d) {
              _dragVelocity = d.velocity.pixelsPerSecond.dx;
              _release(cell);
            },
            onTapUp: (d) {
              final target = _nearestAvailable(d.localPosition.dx / cell - 0.5);
              HapticFeedback.selectionClick();
              _springTo(target, 0);
              widget.onChanged(_all[target]);
            },
            child: SizedBox(
              height: lensSize + 58,
              child: AnimatedBuilder(
                animation: _lens,
                builder: (context, _) {
                  final position = _lens.value;
                  final speed = _dragging
                      ? _dragVelocity / cell
                      : _lens.velocity;
                  final stretch = (speed.abs() / 40).clamp(0.0, 0.38);
                  final hovered = position.round().clamp(0, 8);
                  final lensWeight = _all[hovered];

                  return Stack(
                    clipBehavior: Clip.none,
                    children: [
                      /// Track
                      Positioned(
                        left: cell / 2,
                        right: cell / 2,
                        top: 30 + lensSize / 2,
                        child: Container(
                          height: 2,
                          decoration: BoxDecoration(
                            color: AppColorsTheme.inkLine,
                            borderRadius: BorderRadius.circular(1),
                          ),
                        ),
                      ),

                      /// Glyph per weight
                      for (var i = 0; i < _all.length; i++)
                        Positioned(
                          left: cell * i,
                          width: cell,
                          top: 30,
                          height: lensSize,
                          child: _WeightCell(
                            glyph: widget.glyph,
                            weight: _all[i],
                            family: widget.familyFor(_all[i]),
                            available: _isAvailable(i),
                            closeness: (1 - (position - i).abs()).clamp(
                              0.0,
                              1.0,
                            ),
                          ),
                        ),

                      /// Weight numbers
                      for (var i = 0; i < _all.length; i++)
                        Positioned(
                          left: cell * i,
                          width: cell,
                          top: 34 + lensSize,
                          child: Center(
                            child: Text(
                              '${(i + 1) * 100}',
                              style: TextStyle(
                                fontFamily: AppFonts.iBMPlexSansArabic,
                                fontSize: 10,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                                color: hovered == i
                                    ? AppColorsTheme.clayDeep
                                    : AppColorsTheme.inkMuted,
                                fontWeight: hovered == i
                                    ? FontWeight.w600
                                    : FontWeight.w400,
                              ),
                            ),
                          ),
                        ),

                      /// Liquid lens
                      Positioned(
                        left: cell * (position + 0.5) - lensSize / 2,
                        top: 30,
                        width: lensSize,
                        height: lensSize,
                        child: Transform(
                          alignment: Alignment.center,
                          transform: Matrix4.diagonal3Values(
                            1 + stretch,
                            1 - stretch * 0.45,
                            1,
                          ),
                          child: _Lens(
                            glyph: widget.glyph,
                            weight: lensWeight,
                            family: widget.familyFor(lensWeight),
                            available: _isAvailable(hovered),
                          ),
                        ),
                      ),

                      /// Floating label above the lens
                      Positioned(
                        left: cell * (position + 0.5) - 60,
                        width: 120,
                        top: 0,
                        child: Center(
                          child: AnimatedSwitcher(
                            duration: AppMotion.quick,
                            transitionBuilder: (child, animation) =>
                                FadeTransition(
                                  opacity: animation,
                                  child: ScaleTransition(
                                    scale: Tween(
                                      begin: 0.8,
                                      end: 1.0,
                                    ).animate(animation),
                                    child: child,
                                  ),
                                ),
                            child: Container(
                              key: ValueKey(hovered),
                              padding: const EdgeInsets.symmetric(
                                horizontal: 10,
                                vertical: 3,
                              ),
                              decoration: BoxDecoration(
                                color: _isAvailable(hovered)
                                    ? AppColorsTheme.ink
                                    : AppColorsTheme.inkMuted,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Text(
                                fontWeightLabel(lensWeight),
                                style: const TextStyle(
                                  fontFamily: AppFonts.iBMPlexSansArabic,
                                  fontSize: 11,
                                  color: Colors.white,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  );
                },
              ),
            ),
          );
        },
      ),
    );
  }
}

class _WeightCell extends StatelessWidget {
  final String glyph;
  final FontWeight weight;
  final String? family;
  final bool available;
  final double closeness;

  const _WeightCell({
    required this.glyph,
    required this.weight,
    required this.family,
    required this.available,
    required this.closeness,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Opacity(
        opacity: available ? 1 - closeness * 0.9 : 0.22,
        child: Text(
          glyph,
          style: TextStyle(
            fontFamily: family,
            fontWeight: weight,
            fontSize: 24,
            height: 1.1,
            color: AppColorsTheme.ink,
          ),
        ),
      ),
    );
  }
}

class _Lens extends StatelessWidget {
  final String glyph;
  final FontWeight weight;
  final String? family;
  final bool available;

  const _Lens({
    required this.glyph,
    required this.weight,
    required this.family,
    required this.available,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        gradient: const RadialGradient(
          center: Alignment(-0.3, -0.4),
          colors: [Colors.white, AppColorsTheme.paperCard],
        ),
        border: Border.all(
          color: available ? AppColorsTheme.clay : AppColorsTheme.inkMuted,
          width: 2,
        ),
        boxShadow: const [
          BoxShadow(
            color: AppColorsTheme.shadowInk,
            blurRadius: 18,
            offset: Offset(0, 8),
          ),
        ],
      ),
      child: Center(
        child: Text(
          glyph,
          style: TextStyle(
            fontFamily: family,
            fontWeight: weight,
            fontSize: 34,
            height: 1.1,
            color: available ? AppColorsTheme.ink : AppColorsTheme.inkMuted,
          ),
        ),
      ),
    );
  }
}
