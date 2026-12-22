import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// Round reset button: the arrow spins a full turn every time it is used.
class TestFontsResetView extends StatefulWidget {
  const TestFontsResetView({super.key});

  @override
  State<TestFontsResetView> createState() => _TestFontsResetViewState();
}

class _TestFontsResetViewState extends State<TestFontsResetView> {
  double _turns = 0;

  @override
  Widget build(BuildContext context) {
    return Tooltip(
      message: AppStrings.resetFont.tr(),
      child: AppSpringButtonLayout(
        onTap: () {
          setState(() => _turns -= 1);
          context.read<TestFontsBloc>().add(ResetFontEvent());
        },
        child: Container(
          width: 44,
          height: 44,
          decoration: BoxDecoration(
            color: AppColorsTheme.paperDeep,
            borderRadius: BorderRadius.circular(22),
          ),
          child: AnimatedRotation(
            turns: _turns,
            duration: AppMotion.slower,
            curve: AppMotion.emphasized,
            child: const Icon(
              Icons.refresh_rounded,
              color: AppColorsTheme.clayDeep,
            ),
          ),
        ),
      ),
    );
  }
}
