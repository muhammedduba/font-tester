import 'dart:typed_data';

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

class TestFontsWeightView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsWeightView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSizeText = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize16
        : AppDimensions.fontSize15;

    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        final dropdownOptions = state.uploadedFonts.isNotEmpty
            ? state.uploadedFonts
                  .map(
                    (u) => DropdownFontOption(
                      label: fontWeightLabel(u.weight),
                      // label: u.fileName.split('.').first,
                      weight: u.weight,
                    ),
                  )
                  .toList()
            : standardFontOptions();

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
                    return dropdownOptions.map((opt) {
                      return PopupMenuItem<FontWeight>(
                        value: opt.weight,
                        child: Text(opt.label),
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
                      (() {
                        final match = state.uploadedFonts.firstWhere(
                          (f) =>
                              fontWeightToSliderValue(f.weight) ==
                              state.sliderWeightValue,
                          orElse: () => UploadedFont(
                            fileName: '',
                            familyName: '',
                            weight: state.fontWeight,
                            bytes: Uint8List(0),
                          ),
                        );
                        if (match.fileName.isNotEmpty) {
                          return fontWeightLabel(match.weight);
                          // return match.fileName.split('.').first;
                        } else {
                          return fontWeightLabel(state.fontWeight);
                        }
                      })(),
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
