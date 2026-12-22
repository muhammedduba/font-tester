import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// Italic toggle where the label itself leans over as the switch slides.
class TestFontsItalicView extends StatelessWidget {
  const TestFontsItalicView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      buildWhen: (p, c) => p.isItalic != c.isItalic,
      builder: (context, state) {
        return AppSpringButtonLayout(
          pressedScale: 0.97,
          onTap: () => context.read<TestFontsBloc>().add(
            ToggleItalicEvent(isItalic: !state.isItalic),
          ),
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: state.isItalic ? 1 : 0),
            duration: AppMotion.slow,
            curve: AppMotion.land,
            builder: (context, t, _) {
              return Container(
                height: 52,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                decoration: BoxDecoration(
                  color: AppColorsTheme.paperCard,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(color: AppColorsTheme.inkLine),
                ),
                child: Row(
                  children: [
                    /// Leaning label
                    Transform(
                      transform: Matrix4.skewX(-0.25 * t),
                      alignment: Alignment.bottomCenter,
                      child: Text(
                        AppStrings.italicText.tr(),
                        style: const TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontWeight: FontWeight.w600,
                          fontSize: 15,
                          color: AppColorsTheme.ink,
                        ),
                      ),
                    ),
                    const Spacer(),

                    /// Switch
                    Directionality(
                      textDirection: TextDirection.ltr,
                      child: Container(
                        width: 52,
                        height: 30,
                        padding: const EdgeInsets.all(3),
                        decoration: BoxDecoration(
                          color: Color.lerp(
                            AppColorsTheme.inkLine,
                            AppColorsTheme.clay,
                            t.clamp(0.0, 1.0),
                          ),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Align(
                          alignment: Alignment(-1 + 2 * t, 0),
                          child: Transform.scale(
                            scaleX: 1 + 0.25 * (1 - (2 * t - 1).abs()),
                            child: Container(
                              width: 24,
                              height: 24,
                              decoration: const BoxDecoration(
                                color: Colors.white,
                                shape: BoxShape.circle,
                                boxShadow: [
                                  BoxShadow(
                                    color: AppColorsTheme.shadowInk,
                                    blurRadius: 4,
                                    offset: Offset(0, 2),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        );
      },
    );
  }
}
