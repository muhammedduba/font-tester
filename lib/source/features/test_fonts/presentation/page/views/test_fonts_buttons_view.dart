import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_button_layout.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TestFontsButtonsView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsButtonsView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSize = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize14.sp
        : AppDimensions.fontSize12.sp;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// Get font button
        AppButtonLayout(
          text: AppStrings.getFont.tr(),
          fontSize: fontSize,
          color: AppColorsTheme.primary,
          onPressed: () {
            context.read<TestFontsBloc>().add(GetFontEvent());
          },
        ),

        /// Space
        SizedBox(width: AppDimensions.paddingOrMargin32),

        /// Rests font button
        AppButtonLayout(
          text: AppStrings.resetFont.tr(),
          fontSize: fontSize,
          color: AppColorsTheme.error,
          onPressed: () {
            context.read<TestFontsBloc>().add(ResetFontEvent());
          },
        ),
      ],
    );
  }
}
