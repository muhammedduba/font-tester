import 'package:flutter/painting.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';

/// A font that ships inside the app, so the lab is never empty, even before
/// the user uploads anything.
class BuiltInFont {
  final String family;
  final String displayName;

  /// Short description key (translated).
  final String styleKey;
  final List<FontWeight> weights;

  const BuiltInFont({
    required this.family,
    required this.displayName,
    required this.styleKey,
    required this.weights,
  });

  @override
  bool operator ==(Object other) =>
      other is BuiltInFont && other.family == family;

  @override
  int get hashCode => family.hashCode;
}

abstract class BuiltInFonts {
  static const BuiltInFont plex = BuiltInFont(
    family: AppFonts.iBMPlexSansArabic,
    displayName: 'IBM Plex Sans Arabic',
    styleKey: 'styleSans',
    weights: [
      FontWeight.w100,
      FontWeight.w200,
      FontWeight.w300,
      FontWeight.w400,
      FontWeight.w500,
      FontWeight.w600,
      FontWeight.w700,
    ],
  );

  static const BuiltInFont alexandria = BuiltInFont(
    family: AppFonts.alexandria,
    displayName: 'Alexandria',
    styleKey: 'styleGeometric',
    weights: [
      FontWeight.w300,
      FontWeight.w400,
      FontWeight.w500,
      FontWeight.w600,
      FontWeight.w700,
      FontWeight.w800,
      FontWeight.w900,
    ],
  );

  static const BuiltInFont almarai = BuiltInFont(
    family: AppFonts.almarai,
    displayName: 'Almarai',
    styleKey: 'styleRounded',
    weights: [
      FontWeight.w300,
      FontWeight.w400,
      FontWeight.w700,
      FontWeight.w800,
    ],
  );

  static const BuiltInFont tajawal = BuiltInFont(
    family: AppFonts.tajawal,
    displayName: 'Tajawal',
    styleKey: 'styleModern',
    weights: [
      FontWeight.w400,
      FontWeight.w500,
      FontWeight.w700,
      FontWeight.w800,
    ],
  );

  static const BuiltInFont amiri = BuiltInFont(
    family: AppFonts.amiri,
    displayName: 'Amiri',
    styleKey: 'styleNaskh',
    weights: [FontWeight.w400, FontWeight.w700],
  );

  static const List<BuiltInFont> all = [
    plex,
    alexandria,
    almarai,
    tajawal,
    amiri,
  ];
}
