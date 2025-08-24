import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';

class TestFontsResetVariablesView extends StatelessWidget {
  const TestFontsResetVariablesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        /// text Variable Axes
        AppTextLayout(
          AppStrings.variableAxes.tr(),
          fontWeight: FontWeight.bold,
        ),

        /// Button reset variable axes
        IconButton(
          icon: Icon(Icons.refresh, color: AppColorsTheme.error),
          onPressed: () {
            context.read<TestFontsBloc>().add(ResetVariableAxesEvent());
          },
        ),
      ],
    );
  }
}
