import 'dart:ui';

import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';

/// Frosted glass surface used by the dock, lens and floating bars.
class AppGlassLayout extends StatelessWidget {
  final Widget child;
  final BorderRadius borderRadius;
  final double blur;
  final Color tint;
  final EdgeInsetsGeometry? padding;
  final bool withShadow;
  final bool withBorder;

  const AppGlassLayout({
    super.key,
    required this.child,
    this.borderRadius = const BorderRadius.all(Radius.circular(28)),
    this.blur = 24,
    this.tint = AppColorsTheme.glassWhite,
    this.padding,
    this.withShadow = true,
    this.withBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return DecoratedBox(
      decoration: BoxDecoration(
        borderRadius: borderRadius,
        boxShadow: withShadow
            ? const [
                BoxShadow(
                  color: AppColorsTheme.shadowInk,
                  blurRadius: 30,
                  offset: Offset(0, 12),
                ),
              ]
            : null,
      ),
      child: ClipRRect(
        borderRadius: borderRadius,
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: blur, sigmaY: blur),
          child: DecoratedBox(
            decoration: BoxDecoration(
              color: tint,
              borderRadius: borderRadius,
              border: withBorder
                  ? Border.all(
                      color: Colors.white.withValues(alpha: 0.7),
                      width: 1,
                    )
                  : null,
            ),
            child: Padding(padding: padding ?? EdgeInsets.zero, child: child),
          ),
        ),
      ),
    );
  }
}
