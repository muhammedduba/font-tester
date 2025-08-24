import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/layouts/app_ripple_layout.dart';

class AppTextLayout extends StatelessWidget {
  final String text;
  final TextStyle? textStyle;
  final Color? textColor;
  final double fontSize;
  final FontWeight? fontWeight;
  final double? letterSpacing;
  final TextAlign? textAlign;
  final List<AppTextLayout>? children;
  final Function()? onTap;
  final void Function()? onLongTap;
  final bool? isUnderlineShown;
  final bool? isInlineShown;
  final int? maxLines;
  final double? height;
  final TextDirection? textDirection;
  final TextStyle? childrenTextStyle;
  final bool applyChildrenTextStyle;
  final Color? backgroundColor;
  final bool withBackground;
  final bool isCircularBackground;
  final double backgroundRadius;
  final double? backgroundHorizontalPadding;
  final double? backgroundVerticalPadding;
  final Widget? prefix;
  final Widget? suffix;
  final void Function()? onWidgetTap;
  final bool isCenterVertical;

  final bool isAutoSized;

  const AppTextLayout(
    this.text, {
    super.key,
    this.textStyle,
    this.textColor,
    this.fontSize = 20,
    this.fontWeight = FontWeight.w400,
    this.letterSpacing = 0.0125,
    this.textAlign,
    this.children,
    this.isUnderlineShown,
    this.isInlineShown,
    this.onTap,
    this.maxLines,
    this.textDirection,
    this.height,
    this.childrenTextStyle,
    this.applyChildrenTextStyle = false,
    this.backgroundColor,
    this.withBackground = false,
    this.isCircularBackground = false,
    this.backgroundRadius = 50,
    this.backgroundHorizontalPadding,
    this.backgroundVerticalPadding,
    this.prefix,
    this.suffix,
    this.onWidgetTap,
    this.onLongTap,
    this.isCenterVertical = false,
    this.isAutoSized = false,
  });

  @override
  Widget build(BuildContext context) {
    final isHeightFixed = maxLines != null && maxLines! > 1 || maxLines == null;

    return withBackground
        ? AppRippleLayout(
            radius: backgroundRadius,
            onTap: onWidgetTap,
            child: Ink(
              height: isHeightFixed ? null : height,
              padding: EdgeInsets.symmetric(
                horizontal: backgroundHorizontalPadding ?? 12,
                vertical: backgroundVerticalPadding ?? (isHeightFixed ? 10 : 0),
              ),
              decoration: BoxDecoration(
                color: backgroundColor ?? AppColorsTheme.primary,
                shape: isCircularBackground
                    ? BoxShape.circle
                    : BoxShape.rectangle,
                borderRadius: isCircularBackground
                    ? null
                    : BorderRadius.all(Radius.circular(backgroundRadius)),
              ),
              child: suffix != null || prefix != null
                  ? _getTextWithIconWidget(context)
                  : _getTextWidget(context),
            ),
          )
        : suffix != null || prefix != null
        ? _getTextWithIconWidget(context)
        : _getTextWidget(context);
  }

  Widget _getTextWidget(BuildContext context) {
    final textWidget = isAutoSized
        ? AutoSizeText(
            text,
            maxFontSize: fontSize,
            style: textStyle ?? _getTextStyle(context: context),
            maxLines: maxLines,
            minFontSize: 8,
            overflow: TextOverflow.ellipsis,
          )
        : Text.rich(
            TextSpan(
              text: text,
              children: (children ?? [])
                  .map(
                    (e) => TextSpan(
                      text: e.text,
                      style: applyChildrenTextStyle
                          ? childrenTextStyle
                          : _getTextStyle(appTextWidget: e, context: context),
                      recognizer: TapGestureRecognizer()..onTap = e.onTap,
                    ),
                  )
                  .toList(),
              recognizer: TapGestureRecognizer()..onTap = onTap,
            ),
            textDirection: textDirection,
            key: key,
            textAlign: textAlign,
            style: textStyle ?? _getTextStyle(context: context),
            maxLines: maxLines,
            overflow: maxLines == null ? null : TextOverflow.ellipsis,
          );

    return isCenterVertical
        ? Align(alignment: AlignmentDirectional.centerStart, child: textWidget)
        : textWidget;
  }

  Widget _getTextWithIconWidget(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        // Prefix Icon
        prefix != null
            ? Row(
                children: [
                  // Icon
                  prefix!,

                  // Space
                  const SizedBox(width: 10),
                ],
              )
            : const SizedBox.shrink(),

        // Text
        Expanded(child: _getTextWidget(context)),

        // Suffix Icon
        suffix != null
            ? Row(
                children: [
                  // Space
                  const SizedBox(width: 16),

                  // Icon
                  suffix!,
                ],
              )
            : const SizedBox.shrink(),
      ],
    );
  }

  TextStyle _getTextStyle({
    AppTextLayout? appTextWidget,
    BuildContext? context,
  }) {
    return TextStyle(
      height: appTextWidget?.height ?? height,
      color: appTextWidget?.textColor ?? textColor,
      fontSize: appTextWidget?.fontSize ?? fontSize,
      fontWeight: appTextWidget?.fontWeight ?? fontWeight,
      letterSpacing: letterSpacing,
      fontFamily: AppFonts.iBMPlexSansArabic,
      decoration: appTextWidget?.isUnderlineShown ?? isUnderlineShown ?? false
          ? TextDecoration.underline
          : appTextWidget?.isInlineShown ?? isInlineShown ?? false
          ? TextDecoration.lineThrough
          : TextDecoration.none,
    );
  }
}
