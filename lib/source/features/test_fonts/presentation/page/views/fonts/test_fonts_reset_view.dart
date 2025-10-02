import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_button_layout.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';

class TestFontsResetView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsResetView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSize = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize15
        : AppDimensions.fontSize13;

    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// Text manager fonts
        AppTextLayout(
          AppStrings.managerFonts.tr(),
          fontWeight: FontWeight.bold,
        ),

        /// Rests font button
        AppButtonLayout(
          fontSize: fontSize,
          color: AppColorsTheme.error,
          radius: AppDimensions.radius08,
          text: AppStrings.resetFont.tr(),
          onPressed: () {
            context.read<TestFontsBloc>().add(ResetFontEvent());
          },
        ),
      ],
    );
  }
}
