import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

class TestFontsResetVariablesView extends StatelessWidget {
  const TestFontsResetVariablesView({super.key});

  @override
  Widget build(BuildContext context) {
    return Align(
      alignment: AlignmentDirectional.centerEnd,
      child: AppSpringButtonLayout(
        onTap: () {
          context.read<TestFontsBloc>().add(ResetVariableAxesEvent());
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 8),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.restart_alt_rounded,
                size: 18,
                color: AppColorsTheme.clayDeep,
              ),
              const SizedBox(width: 6),
              Text(
                AppStrings.variableAxes.tr(),
                style: const TextStyle(
                  fontFamily: AppFonts.iBMPlexSansArabic,
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                  color: AppColorsTheme.clayDeep,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
