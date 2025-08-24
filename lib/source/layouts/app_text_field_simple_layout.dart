import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppTextFieldSimpleLayout extends StatelessWidget {
  final TextEditingController? textController;
  final String text;
  final String? hintText;
  final double? fontSize;
  final FontWeight fontWeight;
  final int? minLines;
  final int? maxLines;
  final TextInputAction textInputAction;
  final TextInputType keyboardType;
  final bool obscureText;
  final bool readOnly;
  final bool enabled;
  final FormFieldValidator<String>? validator;
  final TextAlign textAlign;
  final ValueChanged<String>? onChanged;
  final List<TextInputFormatter>? inputFormatters;
  final bool focused;
  final Color textColor;
  final Color backgroundColor;
  final double radius;
  final Widget? suffixIcon;
  final void Function()? onSuffixIconTap;
  final IconData? suffixIconData;
  final String? suffixIconPath;
  final Color suffixIconColor;
  final Widget? prefixIcon;
  final void Function()? onPrefixIconTap;
  final IconData? prefixIconData;
  final String? prefixIconPath;
  final Color prefixIconColor;
  final double horizontalPadding;
  final double verticalPadding;
  final double? height;
  final String title;
  final String? errorText;
  final void Function()? onTap;
  final void Function()? onEditingComplete;
  final int? maxLength;
  final double? titleSize;

  AppTextFieldSimpleLayout({
    super.key,
    TextEditingController? textController,
    this.text = '',
    String? hintText,
    this.fontSize,
    this.fontWeight = FontWeight.normal,
    this.minLines = 1,
    this.maxLines,
    this.textInputAction = TextInputAction.next,
    this.keyboardType = TextInputType.text,
    this.obscureText = false,
    this.readOnly = false,
    this.enabled = true,
    this.validator,
    this.textAlign = TextAlign.start,
    this.onChanged,
    this.inputFormatters,
    this.focused = false,
    this.textColor = AppColorsTheme.onSurface,
    this.backgroundColor = AppColorsTheme.background,
    this.radius = AppDimensions.radius10,
    this.suffixIcon,
    this.onSuffixIconTap,
    this.suffixIconData,
    this.suffixIconPath,
    this.suffixIconColor = AppColorsTheme.iconLight,
    this.prefixIcon,
    this.onPrefixIconTap,
    this.prefixIconData,
    this.prefixIconPath,
    this.prefixIconColor = AppColorsTheme.iconLight,
    this.horizontalPadding = AppDimensions.paddingOrMargin16,
    this.verticalPadding = AppDimensions.paddingOrMargin18,
    this.height = AppDimensions.height100,
    this.title = '',
    this.errorText,
    this.onTap,
    this.onEditingComplete,
    this.maxLength,
    this.titleSize,
  }) : textController = textController ?? TextEditingController(),
       hintText = hintText == null
           ? AppConstants.emptyText
           : hintText.isEmpty
           ? AppStrings.ok.tr()
           : hintText;

  @override
  Widget build(BuildContext context) {
    // Initial Text
    if (text.isNotEmpty) {
      textController?.text = text;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (title.isNotEmpty) ...[
          Padding(
            padding: EdgeInsets.symmetric(
              horizontal: AppDimensions.paddingOrMargin16,
            ),
            child: AppTextLayout(
              title,
              fontWeight: FontWeight.w600,
              fontSize: titleSize ?? AppDimensions.fontSize12.sp,
              textColor: enabled
                  ? AppColorsTheme.onSurfaceVariant
                  : AppColorsTheme.onSurfaceVariant.withValues(alpha: 0.4),
            ),
          ),
          SizedBox(height: AppDimensions.paddingOrMargin8),
        ],
        GestureDetector(
          onTap: readOnly ? onTap : null,
          child: AbsorbPointer(
            absorbing: readOnly,
            child: TextFormField(
              onEditingComplete: onEditingComplete,
              maxLength: maxLength,
              textAlign: textAlign,
              obscureText: obscureText,
              readOnly: readOnly,
              enabled: enabled,
              enableSuggestions: false,
              autocorrect: false,
              textAlignVertical: TextAlignVertical.center,
              cursorColor: AppColorsTheme.primary,
              minLines: minLines,
              maxLines: maxLines ?? 1,
              controller: textController,
              textInputAction: textInputAction,
              keyboardType: keyboardType,
              onChanged: onChanged,
              inputFormatters: inputFormatters,
              style: TextStyle(
                fontSize: fontSize ?? AppDimensions.fontSize14.sp,
                color: textColor,
                fontWeight: fontWeight,
              ),
              decoration: InputDecoration(
                errorText: errorText,
                hintText: hintText,
                // hintText: enabled ? hintText : AppConstants.emptyText,
                hintStyle: TextStyle(
                  color: enabled
                      ? AppColorsTheme.surfaceOutline
                      : AppColorsTheme.surfaceOutline.withValues(alpha: 0.6),
                  fontSize: fontSize ?? AppDimensions.fontSize12.sp,
                  fontWeight: enabled ? FontWeight.w400 : FontWeight.w600,
                ),
                enabled: enabled,
                filled: true,
                fillColor: enabled ? backgroundColor : AppColorsTheme.white01,
                contentPadding: EdgeInsets.symmetric(
                  horizontal: horizontalPadding,
                  vertical: verticalPadding,
                ),
                errorBorder: _getBorderError(),
                border: _getBorder(),
                enabledBorder: _getBorder(),
                focusedBorder: _getBorderEnable(),
                disabledBorder: _getBorder(),
                suffixIcon: _getSuffixIconWidget(),
                prefixIcon: _getPrefixIconWidget(),
                counter: const SizedBox.shrink(),
              ),
              validator: validator,
            ),
          ),
        ),
      ],
    );
  }

  OutlineInputBorder _getBorder() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: const BorderSide(
        color: AppColorsTheme.surface2Container,
        width: AppDimensions.width1_5,
      ),
    );
  }

  OutlineInputBorder _getBorderEnable() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(
        color: AppColorsTheme.primary,
        width: AppDimensions.width02,
      ),
    );
  }

  OutlineInputBorder _getBorderError() {
    return OutlineInputBorder(
      borderRadius: BorderRadius.circular(radius),
      borderSide: BorderSide(
        color: AppColorsTheme.error,
        width: AppDimensions.width1_5,
      ),
    );
  }

  Widget? _getSuffixIconWidget() {
    return suffixIconData != null || suffixIconPath != null
        ? Padding(
            padding: EdgeInsetsDirectional.only(
              end: AppDimensions.paddingOrMargin8,
            ),
            child: IconButton(
              onPressed: onSuffixIconTap,
              icon: Icon(suffixIconData),
              color: suffixIconColor,
            ),
          )
        : suffixIcon;
  }

  Widget? _getPrefixIconWidget() {
    return prefixIconData != null || prefixIconPath != null
        ? IconButton(
            onPressed: onPrefixIconTap,
            icon: Icon(prefixIconData),
            color: prefixIconColor,
          )
        : prefixIcon;
  }
}
