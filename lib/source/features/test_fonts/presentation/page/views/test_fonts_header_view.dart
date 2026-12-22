import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/routes/app_routes.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/translations/app_language.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_glass_layout.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';
import 'package:go_router/go_router.dart';

/// Title, the name of the font on stage (written in that font), language
/// switch and the door to the specimen.
class TestFontsHeaderView extends StatelessWidget {
  const TestFontsHeaderView({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsetsDirectional.fromSTEB(20, 8, 12, 8),
      child: Row(
        children: [
          /// Title + family name
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  AppStrings.pageTestFont.tr(),
                  style: const TextStyle(
                    fontFamily: AppFonts.iBMPlexSansArabic,
                    fontSize: 13,
                    fontWeight: FontWeight.w500,
                    color: AppColorsTheme.inkMuted,
                    letterSpacing: 0.4,
                  ),
                ),
                const SizedBox(height: 2),
                BlocBuilder<TestFontsBloc, TestFontsState>(
                  buildWhen: (p, c) =>
                      p.fontFamily != c.fontFamily ||
                      p.displayFamilyName != c.displayFamilyName,
                  builder: (context, state) {
                    return AnimatedSwitcher(
                      duration: AppMotion.slow,
                      switchInCurve: AppMotion.emphasized,
                      switchOutCurve: AppMotion.exit,
                      transitionBuilder: _blurSwap,
                      layoutBuilder: (current, previous) => Stack(
                        alignment: AlignmentDirectional.centerStart,
                        children: [...previous, if (current != null) current],
                      ),
                      child: Hero(
                        key: ValueKey(state.fontFamily),
                        tag: 'family-title',
                        flightShuttleBuilder: _titleShuttle,
                        child: Material(
                          type: MaterialType.transparency,
                          child: FittedBox(
                            fit: BoxFit.scaleDown,
                            alignment: AlignmentDirectional.centerStart,
                            child: Text(
                              state.displayFamilyName,
                              maxLines: 1,
                              style: TextStyle(
                                fontFamily: state.fontFamily,
                                fontWeight: FontWeight.w600,
                                fontSize: 26,
                                height: 1.2,
                                color: AppColorsTheme.ink,
                              ),
                            ),
                          ),
                        ),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),

          const SizedBox(width: 12),

          /// Language
          _RoundGlassButton(
            onTap: () {
              final isArabic = context.locale.languageCode == arabic;
              context.setLocale(isArabic ? englishLocal : arabicLocal);
            },
            child: Text(
              AppStrings.languageToggle.tr(),
              style: const TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: AppColorsTheme.ink,
              ),
            ),
          ),
          const SizedBox(width: 8),

          /// Specimen
          _RoundGlassButton(
            onTap: () => context.push(AppRoutes.specimenPath),
            child: const Icon(
              Icons.auto_stories_outlined,
              color: AppColorsTheme.ink,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  static Widget _blurSwap(Widget child, Animation<double> animation) {
    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = animation.value;
        return ImageFiltered(
          imageFilter: ImageFilter.blur(
            sigmaX: 8 * (1 - t),
            sigmaY: 8 * (1 - t),
          ),
          child: Opacity(
            opacity: t,
            child: Transform.translate(
              offset: Offset(0, 10 * (1 - t)),
              child: child,
            ),
          ),
        );
      },
    );
  }

  static Widget _titleShuttle(
    BuildContext flightContext,
    Animation<double> animation,
    HeroFlightDirection direction,
    BuildContext fromContext,
    BuildContext toContext,
  ) {
    final toHero = (toContext.widget as Hero).child;
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: AlignmentDirectional.centerStart,
      child: toHero,
    );
  }
}

class _RoundGlassButton extends StatelessWidget {
  final Widget child;
  final VoidCallback onTap;

  const _RoundGlassButton({required this.child, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return AppSpringButtonLayout(
      onTap: onTap,
      pressedScale: 0.86,
      child: AppGlassLayout(
        borderRadius: BorderRadius.circular(22),
        child: SizedBox(width: 44, height: 44, child: Center(child: child)),
      ),
    );
  }
}
