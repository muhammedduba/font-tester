import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/layouts/app_ripple_layout.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppButtonLayout extends StatelessWidget {
  final String text;
  final double? fontSize;
  final double? width;
  final double? height;
  final double? radius;
  final Function()? onPressed;
  final Color color;
  final Color textColor;
  final bool isBordered;
  final bool isSelectedBorder;
  final bool disabled;
  final Widget? icon;
  final Widget? afterTextIcon;
  final EdgeInsetsDirectional? padding;
  final double? paddingHorizontal;
  final double? paddingVertical;
  final bool withLoading;

  const AppButtonLayout({
    super.key,
    required this.text,
    this.fontSize,
    this.width,
    this.height,
    this.radius = AppDimensions.radius25,
    this.isBordered = false,
    this.isSelectedBorder = false,
    required this.onPressed,
    required this.color,
    this.textColor = AppColorsTheme.white01,
    this.disabled = false,
    this.icon,
    this.afterTextIcon,
    this.padding = EdgeInsetsDirectional.zero,
    this.paddingHorizontal,
    this.paddingVertical,
    this.withLoading = true,
  });

  @override
  Widget build(BuildContext context) {
    return AppRippleLayout(
      splashColor: color.withValues(alpha: 0.1),
      radius: radius,
      onTap: disabled ? () => {} : onPressed,
      child: Ink(
        // padding: padding,
        width: width ?? AppDimensions.width100,
        height: height ?? AppDimensions.height40,
        decoration: BoxDecoration(
          // border: Border.all(
          //   color: _getBorderColor(),
          //   width: AppDimensions.thickness02,
          // ),
          color: _getColor(),
          borderRadius: BorderRadius.circular(radius ?? AppDimensions.radius24),
        ),
        child: Directionality(
          textDirection: TextDirection.rtl,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: paddingHorizontal ?? AppDimensions.zero,
              vertical: paddingVertical ?? AppDimensions.zero,
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Icon
                icon != null ? icon! : const SizedBox.shrink(),

                // Space
                SizedBox(
                  width: icon != null
                      ? AppDimensions.paddingOrMargin16
                      : AppDimensions.zero,
                ),

                AppTextLayout(
                  text,
                  textColor: _getTextColor(),
                  fontSize: fontSize ?? AppDimensions.fontSize13.sp,
                  fontWeight: FontWeight.w600,
                ),

                // Space
                SizedBox(
                  width: afterTextIcon != null
                      ? AppDimensions.paddingOrMargin8
                      : AppDimensions.zero,
                ),

                afterTextIcon != null
                    ? afterTextIcon!
                    : const SizedBox.shrink(),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Color _getColor() {
    if (isBordered) {
      return disabled ? AppColorsTheme.black01 : textColor;
    }
    return disabled ? AppColorsTheme.black01 : color;
  }

  Color _getTextColor() {
    if (isBordered) {
      return disabled ? AppColorsTheme.onLight300 : color;
    }
    return disabled ? AppColorsTheme.white01 : textColor;
  }
}
