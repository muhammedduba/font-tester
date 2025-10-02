import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class AppAlertUtils {
  /// Alert for show SnackBar
  static void showSnackBar(BuildContext context, String errorMessage) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(errorMessage),
        backgroundColor: AppColorsTheme.primary,
        duration: const Duration(seconds: 5),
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
