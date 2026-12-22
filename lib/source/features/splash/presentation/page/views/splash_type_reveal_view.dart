import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';

/// "Typographic heartbeat": the app name beats through every weight of
/// IBM Plex Sans Arabic, from hairline to bold, over a drop of ink; then the
/// tagline is drawn underneath and the lab opens.
class SplashTypeRevealView extends StatefulWidget {
  final VoidCallback onFinished;

  const SplashTypeRevealView({super.key, required this.onFinished});

  @override
  State<SplashTypeRevealView> createState() => _SplashTypeRevealViewState();
}

class _SplashTypeRevealViewState extends State<SplashTypeRevealView>
    with SingleTickerProviderStateMixin {
  static const List<FontWeight> _beats = [
    FontWeight.w100,
    FontWeight.w200,
    FontWeight.w300,
    FontWeight.w400,
    FontWeight.w500,
    FontWeight.w600,
    FontWeight.w700,
  ];

  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 2300),
  );

  bool _finished = false;

  @override
  void initState() {
    super.initState();
    _controller.forward().whenComplete(() {
      if (mounted && !_finished) {
        _finished = true;
        widget.onFinished();
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, _) {
        final t = _controller.value;

        /// Weight beats during the first 55%
        final beatT = (t / 0.55).clamp(0.0, 1.0);
        final beat = (beatT * (_beats.length - 1)).round();
        final pulse = 1 + 0.03 * (1 - ((beatT * (_beats.length - 1)) % 1));

        /// Ink drop
        final drop = const Interval(
          0,
          0.6,
          curve: Curves.easeOutCubic,
        ).transform(t);

        /// Tagline and underline
        final tagline = const Interval(
          0.5,
          0.8,
          curve: AppMotion.emphasized,
        ).transform(t);
        final line = const Interval(
          0.45,
          0.85,
          curve: AppMotion.emphasized,
        ).transform(t);

        /// Final lift before handing over
        final lift = const Interval(
          0.85,
          1,
          curve: AppMotion.exit,
        ).transform(t);

        return Opacity(
          opacity: 1 - lift,
          child: Transform.translate(
            offset: Offset(0, -24 * lift),
            child: Stack(
              alignment: Alignment.center,
              children: [
                /// Ink drop
                Container(
                  width: 60 + 260 * drop,
                  height: 60 + 260 * drop,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColorsTheme.clay.withValues(
                      alpha: 0.22 * (1 - drop),
                    ),
                  ),
                ),

                Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Transform.scale(
                      scale: pulse * (0.92 + 0.08 * beatT),
                      child: Text(
                        AppStrings.appName.tr(),
                        style: TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontWeight: _beats[beat],
                          fontSize: 44,
                          color: AppColorsTheme.ink,
                          height: 1.2,
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),

                    /// Underline drawn from the centre outwards
                    Container(
                      width: 140 * line,
                      height: 3,
                      decoration: BoxDecoration(
                        color: AppColorsTheme.clay,
                        borderRadius: BorderRadius.circular(2),
                      ),
                    ),
                    const SizedBox(height: 14),
                    Opacity(
                      opacity: tagline,
                      child: Text(
                        AppStrings.splashTagline.tr(),
                        style: TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 15,
                          letterSpacing: 6 * (1 - tagline) + 0.5,
                          color: AppColorsTheme.inkSoft,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
