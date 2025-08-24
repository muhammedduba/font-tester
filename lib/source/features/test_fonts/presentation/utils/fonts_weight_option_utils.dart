import 'package:flutter/material.dart';

class FontWeightOption {
  final String label;
  final FontWeight value;

  const FontWeightOption({required this.label, required this.value});

  static const List<FontWeightOption> options = [
    FontWeightOption(label: 'Thin (100)', value: FontWeight.w100),
    FontWeightOption(label: 'ExtraLight (200)', value: FontWeight.w200),
    FontWeightOption(label: 'Light (300)', value: FontWeight.w300),
    FontWeightOption(label: 'Regular (400)', value: FontWeight.w400),
    FontWeightOption(label: 'Medium (500)', value: FontWeight.w500),
    FontWeightOption(label: 'SemiBold (600)', value: FontWeight.w600),
    FontWeightOption(label: 'Bold (700)', value: FontWeight.w700),
    FontWeightOption(label: 'ExtraBold (800)', value: FontWeight.w800),
    FontWeightOption(label: 'Black (900)', value: FontWeight.w900),
  ];
}

FontWeight mapWeightValueToFontWeight(double weightValue) {
  final roundedValue = (weightValue / 100).round() * 100;
  switch (roundedValue) {
    case 100:
      return FontWeight.w100;
    case 200:
      return FontWeight.w200;
    case 300:
      return FontWeight.w300;
    case 400:
      return FontWeight.w400;
    case 500:
      return FontWeight.w500;
    case 600:
      return FontWeight.w600;
    case 700:
      return FontWeight.w700;
    case 800:
      return FontWeight.w800;
    case 900:
      return FontWeight.w900;
    default:
      return FontWeight.w400;
  }
}

double fontWeightToSliderValue(FontWeight weight) {
  switch (weight) {
    case FontWeight.w100:
      return 100;
    case FontWeight.w200:
      return 200;
    case FontWeight.w300:
      return 300;
    case FontWeight.w400:
      return 400;
    case FontWeight.w500:
      return 500;
    case FontWeight.w600:
      return 600;
    case FontWeight.w700:
      return 700;
    case FontWeight.w800:
      return 800;
    case FontWeight.w900:
      return 900;
    default:
      return 400;
  }
}
