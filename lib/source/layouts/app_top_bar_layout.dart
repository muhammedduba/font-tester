import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/layouts/app_glass_layout.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// Back button, centred title and an optional trailing widget.
class AppTopBarLayout extends StatelessWidget {
  final String title;
  final VoidCallback onBack;
  final Widget? trailing;

  const AppTopBarLayout({
    super.key,
    required this.title,
    required this.onBack,
    this.trailing,
  });

  @override
  Widget build(BuildContext context) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;

    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
      child: Row(
        children: [
          AppSpringButtonLayout(
            onTap: onBack,
            pressedScale: 0.86,
            child: AppGlassLayout(
              borderRadius: BorderRadius.circular(22),
              child: SizedBox(
                width: 44,
                height: 44,
                child: Icon(
                  isRtl
                      ? Icons.arrow_forward_ios_rounded
                      : Icons.arrow_back_ios_new_rounded,
                  size: 18,
                  color: AppColorsTheme.ink,
                ),
              ),
            ),
          ),
          Expanded(
            child: Text(
              title,
              textAlign: TextAlign.center,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: const TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                fontWeight: FontWeight.w600,
                fontSize: 15,
                color: AppColorsTheme.ink,
              ),
            ),
          ),
          SizedBox(width: 44, height: 44, child: trailing),
        ],
      ),
    );
  }
}
