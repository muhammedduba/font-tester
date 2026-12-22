import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_composer_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/glyph_burst.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/ink_tide_text.dart';

/// The paper card where the preview text lives.
///
/// Pinch it to resize the text, watch style changes wash through it as a
/// tide, and write your own text with the composer at its foot.
class TestFontsStageView extends StatefulWidget {
  const TestFontsStageView({super.key});

  @override
  State<TestFontsStageView> createState() => _TestFontsStageViewState();
}

class _TestFontsStageViewState extends State<TestFontsStageView> {
  double? _pinchStartSize;
  bool _pinching = false;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        final stageColor = state.backgroundColor == Colors.transparent
            ? AppColorsTheme.paperCard
            : state.backgroundColor;
        final isDarkStage = stageColor.computeLuminance() < 0.3;

        return AnimatedContainer(
          duration: AppMotion.slow,
          curve: AppMotion.emphasized,
          decoration: BoxDecoration(
            color: stageColor,
            borderRadius: BorderRadius.circular(32),
            boxShadow: const [
              BoxShadow(
                color: AppColorsTheme.shadowInk,
                blurRadius: 40,
                offset: Offset(0, 18),
              ),
            ],
          ),
          clipBehavior: Clip.antiAlias,
          child: GlyphBurst(
            token: state.uploadBurstToken,
            fontFamily: state.fontFamily,
            fontWeight: state.fontWeight,
            child: Stack(
              children: [
                /// Meta line + preview
                Positioned.fill(
                  child: GestureDetector(
                    onScaleStart: (details) {
                      if (details.pointerCount < 2) return;
                      _pinchStartSize = state.fontSize;
                      setState(() => _pinching = true);
                    },
                    onScaleUpdate: (details) {
                      if (_pinchStartSize == null || details.pointerCount < 2) {
                        return;
                      }
                      context.read<TestFontsBloc>().add(
                        ChangeFontSizeEvent(
                          fontSize: (_pinchStartSize! * details.scale)
                              .roundToDouble(),
                        ),
                      );
                    },
                    onScaleEnd: (_) {
                      _pinchStartSize = null;
                      setState(() => _pinching = false);
                    },
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.fromLTRB(24, 20, 24, 96),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          _MetaLine(state: state, dark: isDarkStage),
                          const SizedBox(height: 18),
                          InkTideText(
                            text: state.previewText,
                            immediate: _pinching,
                            tideColor: AppColorsTheme.clay,
                            style: TextStyle(
                              fontFamily: state.fontFamily,
                              fontWeight: state.fontWeight,
                              fontStyle: state.isItalic
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                              fontSize: state.fontSize,
                              color: state.textColor,
                              height: 1.45,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),

                /// Composer
                const PositionedDirectional(
                  start: 12,
                  end: 12,
                  bottom: 12,
                  child: TestFontsComposerView(),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}

class _MetaLine extends StatelessWidget {
  final TestFontsState state;
  final bool dark;

  const _MetaLine({required this.state, required this.dark});

  @override
  Widget build(BuildContext context) {
    final color = dark ? Colors.white70 : AppColorsTheme.inkMuted;
    final style = TextStyle(
      fontFamily: AppFonts.iBMPlexSansArabic,
      fontSize: 12,
      color: color,
      fontFeatures: const [FontFeature.tabularFigures()],
    );

    return Row(
      children: [
        _Dot(
          color: state.isUploadedActive
              ? AppColorsTheme.clay
              : AppColorsTheme.moss,
        ),
        const SizedBox(width: 8),
        Expanded(
          child: Wrap(
            spacing: 6,
            runSpacing: 2,
            crossAxisAlignment: WrapCrossAlignment.center,
            children: [
              for (final (i, part) in [
                state.isUploadedActive
                    ? AppStrings.sourceUploaded.tr()
                    : AppStrings.sourceBuiltIn.tr(),
                '${state.fontSize.round()} px',
                fontWeightLabel(state.fontWeight),
                if (state.isItalic) AppStrings.italicText.tr(),
              ].indexed) ...[
                if (i > 0) Text('·', style: style),

                /// Each part is its own text, so Arabic and Latin never mix
                Text(
                  part,
                  style: style,
                  textDirection: detectTextDirection(part),
                ),
              ],
            ],
          ),
        ),
      ],
    );
  }
}

class _Dot extends StatelessWidget {
  final Color color;

  const _Dot({required this.color});

  @override
  Widget build(BuildContext context) {
    return AnimatedContainer(
      duration: AppMotion.medium,
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
  }
}
