import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_alert_utils.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';

/// The classic type waterfall, wrapped around a turning drum: sizes roll by
/// like an iOS picker, the one in the middle comes forward and the rest fall
/// back into perspective. Tap a size to use it on the stage.
class SpecimenWaterfallView extends StatelessWidget {
  const SpecimenWaterfallView({super.key});

  static const List<double> _sizes = [
    10,
    12,
    14,
    16,
    18,
    20,
    24,
    28,
    32,
    40,
    48,
    56,
    64,
    72,
    88,
  ];

  @override
  Widget build(BuildContext context) {
    final state = context.read<TestFontsBloc>().state;
    final initial = _sizes.indexWhere((s) => s >= state.fontSize);

    return Column(
      children: [
        Expanded(
          child: BlocBuilder<TestFontsBloc, TestFontsState>(
            buildWhen: (p, c) =>
                p.fontFamily != c.fontFamily ||
                p.fontWeight != c.fontWeight ||
                p.isItalic != c.isItalic ||
                p.previewText != c.previewText ||
                p.fontSize != c.fontSize,
            builder: (context, state) {
              final direction = detectTextDirection(state.previewText);
              final line = state.previewText.split('\n').first;

              return ListWheelScrollView.useDelegate(
                controller: FixedExtentScrollController(
                  initialItem: initial < 0 ? _sizes.length - 1 : initial,
                ),
                itemExtent: 112,
                diameterRatio: 2.4,
                perspective: 0.0028,
                useMagnifier: true,
                magnification: 1.06,
                overAndUnderCenterOpacity: 0.4,
                physics: const FixedExtentScrollPhysics(),
                onSelectedItemChanged: (_) => HapticFeedback.selectionClick(),
                childDelegate: ListWheelChildBuilderDelegate(
                  childCount: _sizes.length,
                  builder: (context, index) {
                    final size = _sizes[index];
                    final active = state.fontSize.round() == size.round();

                    return GestureDetector(
                      behavior: HitTestBehavior.opaque,
                      onTap: () {
                        HapticFeedback.lightImpact();
                        context.read<TestFontsBloc>().add(
                          ChangeFontSizeEvent(fontSize: size),
                        );
                        AppAlertUtils.showSnackBar(
                          context,
                          AppStrings.sizeApplied.tr(args: ['${size.round()}']),
                        );
                      },
                      child: Padding(
                        padding: const EdgeInsets.symmetric(horizontal: 20),
                        child: Row(
                          children: [
                            /// Size badge
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 300),
                              width: 44,
                              padding: const EdgeInsets.symmetric(vertical: 4),
                              decoration: BoxDecoration(
                                color: active
                                    ? AppColorsTheme.clay
                                    : AppColorsTheme.paperDeep,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: Text(
                                '${size.round()}',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontFamily: AppFonts.iBMPlexSansArabic,
                                  fontSize: 12,
                                  fontWeight: FontWeight.w600,
                                  color: active
                                      ? Colors.white
                                      : AppColorsTheme.inkSoft,
                                ),
                              ),
                            ),
                            const SizedBox(width: 14),

                            /// Line at that size
                            Expanded(
                              child: _SingleLine(
                                text: line,
                                direction: direction,
                                style: TextStyle(
                                  fontFamily: state.fontFamily,
                                  fontWeight: state.fontWeight,
                                  fontStyle: state.isItalic
                                      ? FontStyle.italic
                                      : FontStyle.normal,
                                  fontSize: size,
                                  color: AppColorsTheme.ink,
                                  height: 1.2,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              );
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.only(bottom: 12, top: 4),
          child: Text(
            AppStrings.tapRowHint.tr(),
            style: const TextStyle(
              fontFamily: AppFonts.iBMPlexSansArabic,
              fontSize: 12,
              color: AppColorsTheme.inkMuted,
            ),
          ),
        ),
      ],
    );
  }
}

/// One line that starts where its script starts reading (right for Arabic,
/// left for Latin) and is cut where it runs past the edge.
class _SingleLine extends StatelessWidget {
  final String text;
  final TextDirection direction;
  final TextStyle style;

  const _SingleLine({
    required this.text,
    required this.direction,
    required this.style,
  });

  @override
  Widget build(BuildContext context) {
    final rtl = direction == TextDirection.rtl;

    return ClipRect(
      child: OverflowBox(
        maxWidth: double.infinity,
        alignment: rtl ? Alignment.centerRight : Alignment.centerLeft,
        child: Text(
          text,
          maxLines: 1,
          softWrap: false,
          textDirection: direction,
          style: style,
        ),
      ),
    );
  }
}
