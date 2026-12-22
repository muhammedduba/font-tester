import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_alert_utils.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';

/// A ladder of every weight the font has, each rung written in its weight,
/// with a bar that shows how heavy it is.
class SpecimenWeightsView extends StatelessWidget {
  const SpecimenWeightsView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        final weights = state.availableWeights;
        final text = state.previewText.split('\n').first;
        final direction = detectTextDirection(text);

        return ListView.separated(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
          itemCount: weights.length + 1,
          separatorBuilder: (_, _) => const SizedBox(height: 10),
          itemBuilder: (context, index) {
            if (index == weights.length) {
              return Padding(
                padding: const EdgeInsets.only(top: 6),
                child: Text(
                  AppStrings.tapWeightHint.tr(),
                  textAlign: TextAlign.center,
                  style: const TextStyle(
                    fontFamily: AppFonts.iBMPlexSansArabic,
                    fontSize: 12,
                    color: AppColorsTheme.inkMuted,
                  ),
                ),
              );
            }

            final weight = weights[index];
            final value = fontWeightToSliderValue(weight);
            final active = weight == state.fontWeight;

            return AppStaggerLayout(
              index: index,
              child: AppSpringButtonLayout(
                pressedScale: 0.97,
                onTap: () {
                  HapticFeedback.lightImpact();
                  context.read<TestFontsBloc>().add(
                    ChangeFontWeightSliderEvent(weightValue: value),
                  );
                  AppAlertUtils.showSnackBar(
                    context,
                    AppStrings.weightApplied.tr(
                      args: [fontWeightLabel(weight)],
                    ),
                  );
                },
                child: AnimatedContainer(
                  duration: AppMotion.medium,
                  curve: AppMotion.emphasized,
                  padding: const EdgeInsets.fromLTRB(16, 12, 16, 14),
                  decoration: BoxDecoration(
                    color: active
                        ? AppColorsTheme.ink
                        : AppColorsTheme.paperCard,
                    borderRadius: BorderRadius.circular(22),
                    border: Border.all(
                      color: active
                          ? AppColorsTheme.ink
                          : AppColorsTheme.inkLine,
                    ),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Row(
                        children: [
                          Text(
                            fontWeightLabel(weight),
                            style: TextStyle(
                              fontFamily: AppFonts.iBMPlexSansArabic,
                              fontSize: 12,
                              fontWeight: FontWeight.w600,
                              color: active
                                  ? Colors.white70
                                  : AppColorsTheme.inkMuted,
                            ),
                          ),
                          const SizedBox(width: 10),

                          /// Heaviness bar
                          Expanded(
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: TweenAnimationBuilder<double>(
                                tween: Tween(begin: 0, end: value / 900),
                                duration: AppMotion.slower,
                                curve: AppMotion.emphasized,
                                builder: (context, v, _) =>
                                    FractionallySizedBox(
                                      widthFactor: v,
                                      child: Container(
                                        height: 3 + 5 * v,
                                        decoration: BoxDecoration(
                                          color: AppColorsTheme.clay,
                                          borderRadius: BorderRadius.circular(
                                            4,
                                          ),
                                        ),
                                      ),
                                    ),
                              ),
                            ),
                          ),
                        ],
                      ),
                      const SizedBox(height: 8),
                      Text(
                        text,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        textDirection: direction,
                        style: TextStyle(
                          fontFamily: state.familyForWeight(weight),
                          fontWeight: weight,
                          fontStyle: state.isItalic
                              ? FontStyle.italic
                              : FontStyle.normal,
                          fontSize: 24,
                          height: 1.35,
                          color: active ? Colors.white : AppColorsTheme.ink,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
