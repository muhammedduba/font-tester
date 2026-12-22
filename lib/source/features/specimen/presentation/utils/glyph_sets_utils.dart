/// A group of characters shown in the specimen grid.
class GlyphSet {
  /// Translation key of the tab title
  final String titleKey;
  final List<String> glyphs;
  final bool isArabic;

  const GlyphSet({
    required this.titleKey,
    required this.glyphs,
    this.isArabic = false,
  });
}

List<String> _chars(String text) =>
    text.runes.map(String.fromCharCode).toList(growable: false);

abstract class GlyphSets {
  static final GlyphSet arabic = GlyphSet(
    titleKey: 'glyphSetArabic',
    isArabic: true,
    glyphs:
        _chars('ابتثجحخدذرزسشصضطظعغفقكلمنهوي') +
        _chars('ءآأإةىئؤ') +
        const ['لا'],
  );

  static final GlyphSet upper = GlyphSet(
    titleKey: 'glyphSetUpper',
    glyphs: _chars('ABCDEFGHIJKLMNOPQRSTUVWXYZ'),
  );

  static final GlyphSet lower = GlyphSet(
    titleKey: 'glyphSetLower',
    glyphs: _chars('abcdefghijklmnopqrstuvwxyz'),
  );

  static final GlyphSet digits = GlyphSet(
    titleKey: 'glyphSetDigits',
    glyphs: _chars('٠١٢٣٤٥٦٧٨٩0123456789'),
  );

  static final GlyphSet symbols = GlyphSet(
    titleKey: 'glyphSetSymbols',
    glyphs: _chars('،؛؟!.,:;()[]«»"\'-—_/@#\$%٪&*+=<>~'),
  );

  static final List<GlyphSet> all = [arabic, upper, lower, digits, symbols];

  static GlyphSet at(int index) => all[index.clamp(0, all.length - 1)];
}

/// Letters that never join to the next letter (only isolated + final forms)
const Set<String> arabicNonJoining = {
  'ا',
  'د',
  'ذ',
  'ر',
  'ز',
  'و',
  'ء',
  'آ',
  'أ',
  'إ',
  'ة',
  'ؤ',
  'ى',
  'لا',
};

/// Unicode code point label like U+0628
String codePointLabel(String glyph) {
  return glyph.runes
      .map((r) => 'U+${r.toRadixString(16).toUpperCase().padLeft(4, '0')}')
      .join(' ');
}
