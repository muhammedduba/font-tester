import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';

class AppLiquidSegmentItem {
  final IconData icon;
  final String label;

  const AppLiquidSegmentItem({required this.icon, required this.label});
}

/// Segmented control whose pill behaves like a drop of liquid.
///
/// When the selection moves, the edge facing the target leaves first and the
/// other edge follows later, so the pill stretches across the gap and then
/// pulls itself together at the new tab.
class AppLiquidSegmentLayout extends StatefulWidget {
  final List<AppLiquidSegmentItem> items;
  final int selectedIndex;
  final ValueChanged<int> onChanged;
  final double height;

  const AppLiquidSegmentLayout({
    super.key,
    required this.items,
    required this.selectedIndex,
    required this.onChanged,
    this.height = 48,
  });

  @override
  State<AppLiquidSegmentLayout> createState() => _AppLiquidSegmentLayoutState();
}

class _AppLiquidSegmentLayoutState extends State<AppLiquidSegmentLayout>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: AppMotion.slow,
    value: 1,
  );

  late double _from = widget.selectedIndex.toDouble();
  late int _to = widget.selectedIndex;

  @override
  void didUpdateWidget(covariant AppLiquidSegmentLayout oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedIndex != widget.selectedIndex) {
      _from = _currentVisualIndex();
      _to = widget.selectedIndex;
      _controller.forward(from: 0);
    }
  }

  /// Where the pill visually is right now (it may be mid-flight)
  double _currentVisualIndex() =>
      _from + (_to - _from) * Curves.easeOutCubic.transform(_controller.value);

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final count = widget.items.length;
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Container(
      height: widget.height,
      padding: const EdgeInsets.all(4),
      decoration: BoxDecoration(
        color: AppColorsTheme.paperDeep.withValues(alpha: 0.7),
        borderRadius: BorderRadius.circular(widget.height / 2),
      ),
      child: LayoutBuilder(
        builder: (context, constraints) {
          final cell = constraints.maxWidth / count;

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, _) {
              final t = _controller.value;
              final from = _from;
              final to = _to.toDouble();
              final forward = to >= from;

              /// Leading edge moves on a fast curve, trailing on a slow one.
              final fast = const Interval(
                0,
                0.6,
                curve: Curves.easeOutCubic,
              ).transform(t);
              final slow = const Interval(
                0.15,
                1,
                curve: AppMotion.land,
              ).transform(t);

              final startIndex = forward
                  ? from + (to - from) * slow
                  : from + (to - from) * fast;
              final endIndex = forward
                  ? from + (to - from) * fast
                  : from + (to - from) * slow;

              double left = startIndex * cell;
              double width = (endIndex - startIndex) * cell + cell;
              if (isRtl) {
                left = constraints.maxWidth - left - width;
              }

              return Stack(
                children: [
                  /// The liquid pill
                  Positioned(
                    left: left,
                    top: 0,
                    bottom: 0,
                    width: width,
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        color: AppColorsTheme.paperCard,
                        borderRadius: BorderRadius.circular(widget.height / 2),
                        boxShadow: const [
                          BoxShadow(
                            color: AppColorsTheme.shadowInk,
                            blurRadius: 12,
                            offset: Offset(0, 4),
                          ),
                        ],
                      ),
                    ),
                  ),

                  /// Labels
                  Row(
                    children: [
                      for (var i = 0; i < count; i++)
                        Expanded(
                          child: _SegmentLabel(
                            item: widget.items[i],
                            selected: i == widget.selectedIndex,
                            onTap: () {
                              if (i == widget.selectedIndex) return;
                              HapticFeedback.selectionClick();
                              widget.onChanged(i);
                            },
                          ),
                        ),
                    ],
                  ),
                ],
              );
            },
          );
        },
      ),
    );
  }
}

class _SegmentLabel extends StatelessWidget {
  final AppLiquidSegmentItem item;
  final bool selected;
  final VoidCallback onTap;

  const _SegmentLabel({
    required this.item,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final color = selected ? AppColorsTheme.ink : AppColorsTheme.inkMuted;

    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: onTap,
      child: Center(
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: selected ? 1 : 0),
          duration: AppMotion.medium,
          curve: AppMotion.emphasized,
          builder: (context, value, _) {
            return Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Transform.scale(
                  scale: 0.9 + 0.15 * value,
                  child: Icon(item.icon, size: 18, color: color),
                ),
                const SizedBox(width: 6),
                Flexible(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.fade,
                    softWrap: false,
                    style: TextStyle(
                      fontFamily: AppFonts.iBMPlexSansArabic,
                      fontSize: 13,
                      color: color,
                      fontWeight: FontWeight.lerp(
                        FontWeight.w400,
                        FontWeight.w600,
                        value,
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
  }
}
