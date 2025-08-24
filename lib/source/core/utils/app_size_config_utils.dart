import 'package:flutter/material.dart';

/// Global class for responsive screen
class AppSizeConfigUtils {
  late double appBarHeight;
  static late String langCode;
  static late double bodyHeight;
  static late double screenWidth;
  late MediaQueryData mediaQueryData;
  static late double statusBarHeight;

  void init(BuildContext context) {
    mediaQueryData = MediaQuery.of(context);
    screenWidth = mediaQueryData.size.width;
    statusBarHeight = mediaQueryData.padding.top;
    appBarHeight = AppBar().preferredSize.height;
    bodyHeight = mediaQueryData.size.height - statusBarHeight - appBarHeight;
    langCode = Localizations.localeOf(context).languageCode;
  }
}

double getProportionateScreenHeight(double inputHeight) {
  double screenHeight = AppSizeConfigUtils.bodyHeight;
  return (inputHeight / 812.0) * screenHeight;
}

double getProportionateScreenWidth(double inputWidth) {
  double screenWidth = AppSizeConfigUtils.screenWidth;
  return (inputWidth / 375.0) * screenWidth;
}

EdgeInsetsGeometry screenPadding({double? padding}) {
  return EdgeInsets.symmetric(
    horizontal: padding ?? AppSizeConfigUtils.screenWidth * .02,
  );
}
