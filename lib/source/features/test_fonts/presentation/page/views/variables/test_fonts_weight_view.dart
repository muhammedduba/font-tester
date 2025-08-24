import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TestFontsWeightView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsWeightView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSizeText = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize14.sp
        : AppDimensions.fontSize13.sp;

    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        return Column(
          children: [
            /// change weight by drop down
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Weight text
                AppTextLayout(
                  AppStrings.weightText.tr(),
                  fontWeight: FontWeight.bold,
                ),

                /// Drop down weight
                PopupMenuButton<FontWeight>(
                  onSelected: (FontWeight weight) {
                    context.read<TestFontsBloc>().add(
                      ChangeFontWeightDropdownEvent(fontWeight: weight),
                    );
                  },
                  itemBuilder: (BuildContext context) {
                    return FontWeightOption.options.map((option) {
                      return PopupMenuItem<FontWeight>(
                        value: option.value,
                        child: Text(option.label),
                      );
                    }).toList();
                  },

                  /// Text drop down
                  child: Container(
                    padding: const EdgeInsets.all(
                      AppDimensions.paddingOrMargin8,
                    ),
                    decoration: BoxDecoration(
                      border: Border.all(color: AppColorsTheme.gray03),
                      borderRadius: BorderRadius.circular(
                        AppDimensions.radius08,
                      ),
                    ),
                    child: AppTextLayout(
                      fontSize: fontSizeText,
                      FontWeightOption.options
                          .firstWhere(
                            (option) {
                              return option.value == state.fontWeight;
                            },
                            orElse: () {
                              return FontWeightOption(
                                label: AppConstants.regularDefault,
                                value: FontWeight.w400,
                              );
                            },
                          )
                          .label,
                    ),
                  ),
                ),
              ],
            ),

            /// Slider
            Slider(
              value: state.sliderWeightValue,
              activeColor: AppColorsTheme.primary,
              max: AppConstants.maximumSliderValue,
              min: AppConstants.minimumSliderValue,
              label: state.sliderWeightValue.round().toString(),
              onChanged: (value) {
                context.read<TestFontsBloc>().add(
                  ChangeFontWeightSliderEvent(weightValue: value),
                );
              },
            ),
          ],
        );
      },
    );
  }
}
