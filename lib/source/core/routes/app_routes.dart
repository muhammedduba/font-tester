abstract class AppRoutes {
  /// Splash
  static const String splash = '/';

  /// Test font
  static const String testFonts = '/testFonts';

  /// Specimen (child of test fonts)
  static const String specimen = 'specimen';
  static const String specimenPath = '$testFonts/$specimen';

  /// Glyph detail (child of specimen)
  static const String glyph = 'glyph/:set/:index';

  static String glyphPath({required int set, required int index}) =>
      '$specimenPath/glyph/$set/$index';
}
