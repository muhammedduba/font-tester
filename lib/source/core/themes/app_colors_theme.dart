import 'package:flutter/material.dart';

abstract class AppColorsTheme {
  /// Global widgets
  static const Color primary = Color(0xff1D94D2);
  static const Color secondary = Color(0xff2D599C);
  static const Color onPrimaryContainer = Color(0xff0C3E58);
  static const Color onSurface = Color(0xff2B343B);
  static const Color onSurfaceVariant = Color(0xff4A5259);
  static const Color surface2Container = Color(0xffE8E9EA);
  static const Color surfaceOutline = Color(0xff8E9397);
  static const Color surface2Low = Color(0xffEDEEEE);
  static const Color surface2Lowest = Color(0xffF6F6F7);
  static const Color background = Color(0xFFFEFEFE);
  static const Color onBackground = Color(0xFF191C1D);
  static const Color onError = Color(0xFFFFF6F6);
  static const Color error = Color(0xFFE62B2B);
  static const Color errorContainer = Color(0xFFFCE7E7);
  static const Color onPrimaryFixedVariant = Color(0xFF156995);
  static const Color secondaryFixedDim = Color(0xFFBFCEE5);
  static const Color primaryFixedDim = Color(0xFFB9DEF1);
  static const Color primaryContainer = Color(0xFFE8F4FB);

  static const Color btnColor = Color(0xff9c7fbf);
  static const Color textColor = Color(0xff381853);
  static const Color darkPrimary = Color(0xff4c2f64);
  static const Color black00 = Color(0x00000000);
  static const Color whiteColor = Color(0xFFFFFFFF);
  static const Color whiteBlue = Color(0xfff3f7fb);
  static const Color onLight500 = Color(0xFFF0F0F0);
  static const Color onLight300 = Color(0xFF939393);
  static const Color failedColor = Color(0xffFF0000);
  static const Color successColor = Color(0xff09ad56);
  static const Color warningLight = Color(0xffe7831c);
  static const Color gray01 = Color(0xFFF5F5F4);
  static const Color gray02 = Color(0xFFD9D9D9);
  static const Color gray03 = Color(0xFF959494);
  static const Color notFound = Color(0xffc3bacb);
  static const Color black01 = Color(0xFF08010E);
  static const Color white01 = Colors.white;
  static const Color borderColor = Color(0xFFDDD6D6);
  static const Color textHeaderColor = Color(0xFF545466);
  static const Color accentColor = Color(0xFF007CB0);
  static const Color borderField = Color(0xffC9C9C9);
  static const Color iconLight = onLight300;
  static const Color hintText = Color(0xff9F9F9F);
  static const Color onPrimary = Color(0xFFFFFFFF);
  static const Color backgroundButton = Color(0xFFF9F3F6);
  static const Color textButton = Color(0xFF4A4549);
  static const Color backgroundHeader = Color(0xFFE8E8E8);
  static const Color backgroundFooter01 = Color(0xFFF5F3F5);
  static const Color backgroundButtonError = Color(0xFFFFDAD6);
  static const Color backgroundTestCheck = Color(0xFFF5F4FB);
  static const Color backgroundCheck = Color(0xFF16C47F);
  static const Color borderTestCheck = Color(0xFFD4D3D9);

  static const Color background8 = Color(0xff406491);
  static const Color background9 = Color(0xff4c75a9);

  static const Color lightPrimary = Color(0xff75B1FB);
  static const Color lightGray = Color(0xffF5F5F5);
  static const Color black = Color(0xff000000);
  static const Color gray = Color(0xffD9D9D9);
  static const Color success = Color(0xff91de45);
  static const Color warning = Color(0xffeeb95d);

  /// region Font Lab palette (warm paper + ink + terracotta)
  static const Color paper = Color(0xFFF6F1EA);
  static const Color paperDeep = Color(0xFFEDE6DB);
  static const Color paperCard = Color(0xFFFFFCF8);
  static const Color ink = Color(0xFF1F1B17);
  static const Color inkSoft = Color(0xFF5E564E);
  static const Color inkMuted = Color(0xFF9F968C);
  static const Color inkLine = Color(0xFFE3DACD);
  static const Color clay = Color(0xFFD97757);
  static const Color clayDeep = Color(0xFFB85C3E);
  static const Color claySoft = Color(0xFFF5E0D6);
  static const Color moss = Color(0xFF6E8B6A);
  static const Color night = Color(0xFF26221E);
  static const Color glassWhite = Color(0xB8FFFDF9);
  static const Color shadowInk = Color(0x1F1F1B17);

  /// Swatches for quick text / background color
  static const List<Color> textSwatches = [
    ink,
    clay,
    Color(0xFF2E5E8C),
    moss,
    Color(0xFF8A4FB5),
    Color(0xFFC9A227),
    Color(0xFFFFFFFF),
  ];

  static const List<Color> backgroundSwatches = [
    Colors.transparent,
    paperCard,
    claySoft,
    Color(0xFFE4EEF7),
    Color(0xFFE7EFE4),
    Color(0xFFFFF4CC),
    night,
  ];
}
