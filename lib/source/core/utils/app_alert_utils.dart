import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppAlertUtils {
  /// Alert for show SnackBar (floating ink pill)
  static void showSnackBar(BuildContext context, String errorMessage) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.hideCurrentSnackBar();
    messenger.showSnackBar(
      SnackBar(
        content: Text(
          errorMessage,
          textAlign: TextAlign.center,
          style: const TextStyle(
            fontFamily: AppFonts.iBMPlexSansArabic,
            fontWeight: FontWeight.w500,
            color: Colors.white,
          ),
        ),
        behavior: SnackBarBehavior.floating,
        backgroundColor: AppColorsTheme.ink,
        elevation: 0,
        margin: const EdgeInsets.fromLTRB(48, 0, 48, 24),
        shape: const StadiumBorder(),
        duration: const Duration(seconds: 2),
      ),
    );
  }

  /// Alert for show Toast
  static void showToast({
    Color? color,
    ToastGravity? gravity,
    required String message,
  }) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_LONG,
      gravity: gravity ?? ToastGravity.BOTTOM,
      backgroundColor: color ?? AppColorsTheme.primary,
      fontSize: AppDimensions.fontSize15.sp,
    );
  }
}
