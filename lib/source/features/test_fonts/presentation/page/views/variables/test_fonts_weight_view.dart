import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/weight_lens_rail.dart';

class TestFontsWeightView extends StatelessWidget {
  const TestFontsWeightView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      buildWhen: (p, c) =>
          p.fontWeight != c.fontWeight ||
          p.fontFamily != c.fontFamily ||
          p.uploadedFonts != c.uploadedFonts ||
          p.fontSource != c.fontSource ||
          p.selectedBuiltInFont != c.selectedBuiltInFont,
      builder: (context, state) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text(
                  AppStrings.weightText.tr(),
                  style: const TextStyle(
                    fontFamily: AppFonts.iBMPlexSansArabic,
                    fontWeight: FontWeight.w600,
                    fontSize: 15,
                    color: AppColorsTheme.ink,
                  ),
                ),
                const Spacer(),
                Text(
                  AppStrings.weightsCount.tr(
                    args: ['${state.availableWeights.length}'],
                  ),
                  style: const TextStyle(
                    fontFamily: AppFonts.iBMPlexSansArabic,
                    fontSize: 12,
                    color: AppColorsTheme.inkMuted,
                  ),
                ),
              ],
            ),
            const SizedBox(height: 4),
            WeightLensRail(
              selected: mapWeightValueToFontWeight(
                fontWeightToSliderValue(state.fontWeight),
              ),
              available: state.availableWeights,
              familyFor: state.familyForWeight,
              onChanged: (weight) {
                context.read<TestFontsBloc>().add(
                  ChangeFontWeightSliderEvent(
                    weightValue: fontWeightToSliderValue(weight),
                  ),
                );
              },
            ),
            Text(
              AppStrings.dragLensHint.tr(),
              textAlign: TextAlign.center,
              style: const TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                fontSize: 11.5,
                color: AppColorsTheme.inkMuted,
              ),
            ),
          ],
        );
      },
    );
  }
}
