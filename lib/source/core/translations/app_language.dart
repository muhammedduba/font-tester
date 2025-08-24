import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/values/enums/language_type_enum.dart';

const String arabic = 'ar';
const String english = 'en';
const String assetPathLocalisation = 'assets/languages';

const Locale arabicLocal = Locale('ar', 'SA');
const Locale englishLocal = Locale('en', 'US');

extension LanguageTypeExtension on LanguageType {
  String getValue() {
    switch (this) {
      case LanguageType.english:
        return english;
      case LanguageType.arabic:
        return arabic;
    }
  }
}
