import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/rolling_number.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/size_dial.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

class TestFontsSizeView extends StatelessWidget {
  const TestFontsSizeView({super.key});

  static const List<double> _presets = [12, 18, 24, 32, 48, 64, 96, 128];

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      buildWhen: (p, c) => p.fontSize != c.fontSize,
      builder: (context, state) {
        final bloc = context.read<TestFontsBloc>();

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            /// Big number with - / +
            Row(
              children: [
                _StepButton(
                  icon: Icons.remove_rounded,
                  onTap: () => bloc.add(DecreaseFontSizeEvent()),
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.baseline,
                    textBaseline: TextBaseline.alphabetic,
                    children: [
                      RollingNumber(
                        value: state.fontSize.round(),
                        style: const TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 34,
                          fontWeight: FontWeight.w600,
                          color: AppColorsTheme.ink,
                          height: 1.1,
                        ),
                      ),
                      const SizedBox(width: 4),
                      Text(
                        'px',
                        style: const TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 14,
                          color: AppColorsTheme.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
                _StepButton(
                  icon: Icons.add_rounded,
                  onTap: () => bloc.add(IncreaseFontSizeEvent()),
                ),
              ],
            ),

            /// Dial
            SizeDial(
              value: state.fontSize,
              min: AppConstants.minimumFontSize,
              max: AppConstants.maximumFontSize,
              onChanged: (value) =>
                  bloc.add(ChangeFontSizeEvent(fontSize: value)),
            ),
            const SizedBox(height: 6),

            /// Presets
            SizedBox(
              height: 32,
              child: ListView.separated(
                scrollDirection: Axis.horizontal,
                itemCount: _presets.length,
                separatorBuilder: (_, _) => const SizedBox(width: 6),
                itemBuilder: (context, index) {
                  final size = _presets[index];
                  final selected = state.fontSize.round() == size.round();
                  return AppSpringButtonLayout(
                    onTap: () => bloc.add(ChangeFontSizeEvent(fontSize: size)),
                    child: AnimatedContainer(
                      duration: AppMotion.medium,
                      curve: AppMotion.emphasized,
                      padding: const EdgeInsets.symmetric(horizontal: 14),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColorsTheme.ink
                            : AppColorsTheme.paperDeep,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        size.round().toString(),
                        style: TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 12.5,
                          fontWeight: FontWeight.w500,
                          color: selected
                              ? Colors.white
                              : AppColorsTheme.inkSoft,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 8),
            Text(
              AppStrings.pinchHint.tr(),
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

class _StepButton extends StatelessWidget {
  final IconData icon;
  final VoidCallback onTap;

  const _StepButton({required this.icon, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppSpringButtonLayout(
      onTap: onTap,
      pressedScale: 0.85,
      child: Container(
        width: 44,
        height: 44,
        decoration: BoxDecoration(
          color: AppColorsTheme.paperDeep,
          borderRadius: BorderRadius.circular(22),
        ),
        child: Icon(icon, color: AppColorsTheme.ink),
      ),
    );
  }
}
