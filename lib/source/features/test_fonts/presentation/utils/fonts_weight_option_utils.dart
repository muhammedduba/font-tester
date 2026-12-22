import 'dart:typed_data';
import 'dart:ui';

class UploadedFont {
  final String fileName;
  final String familyName;
  final FontWeight weight;
  final Uint8List bytes;

  UploadedFont({
    required this.fileName,
    required this.familyName,
    required this.weight,
    required this.bytes,
  });

  /// File name without extension and weight words, e.g. "Cairo-Bold.ttf" -> "Cairo"
  String get displayName {
    var name = fileName.split('.').first;
    name = name.replaceAll(
      RegExp(
        r'[-_ ]?(thin|hairline|extralight|ultralight|light|regular|normal|book|medium|semibold|demibold|bold|extrabold|ultrabold|black|heavy|italic|w?[1-9]00)$',
        caseSensitive: false,
      ),
      '',
    );
    return name.isEmpty ? fileName : name;
  }
}

/// Helper: label for a FontWeight (e.g. "Thin (100)").
String fontWeightLabel(FontWeight w) {
  switch (w) {
    case FontWeight.w100:
      return 'Thin (100)';
    case FontWeight.w200:
      return 'ExtraLight (200)';
    case FontWeight.w300:
      return 'Light (300)';
    case FontWeight.w400:
      return 'Regular (400)';
    case FontWeight.w500:
      return 'Medium (500)';
    case FontWeight.w600:
      return 'SemiBold (600)';
    case FontWeight.w700:
      return 'Bold (700)';
    case FontWeight.w800:
      return 'ExtraBold (800)';
    case FontWeight.w900:
      return 'Black (900)';
    default:
      return 'Regular (400)';
  }
}

/// Map numerical slider value to FontWeight (100..900).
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

/// Map FontWeight to slider numeric value (100..900).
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

/// Attempts to infer FontWeight from filename (case-insensitive).
/// Returns null if not able to reliably detect.
FontWeight? inferWeightFromFileName(String fileName) {
  final name = fileName.toLowerCase();
  // check keywords first
  if (name.contains('thin') || name.contains('w100') || name.contains('100')) {
    return FontWeight.w100;
  }
  if (name.contains('extralight') ||
      name.contains('extra-light') ||
      name.contains('w200') ||
      name.contains('200')) {
    return FontWeight.w200;
  }
  if (name.contains('light') && !name.contains('extralight')) {
    return FontWeight.w300;
  }
  if (name.contains('regular') ||
      name.contains('normal') ||
      name.contains('w400') ||
      name.contains('-400') ||
      name.contains('_400')) {
    return FontWeight.w400;
  }
  if (name.contains('medium') ||
      name.contains('w500') ||
      name.contains('500')) {
    return FontWeight.w500;
  }
  if (name.contains('semibold') ||
      name.contains('semi-bold') ||
      name.contains('semi_bold') ||
      name.contains('w600') ||
      name.contains('600')) {
    return FontWeight.w600;
  }
  if (name.contains('bold') &&
      !name.contains('semibold') &&
      !name.contains('semi-bold')) {
    return FontWeight.w700;
  }
  if (name.contains('extrabold') ||
      name.contains('extra-bold') ||
      name.contains('w800') ||
      name.contains('800')) {
    return FontWeight.w800;
  }
  if (name.contains('black') ||
      name.contains('heavy') ||
      name.contains('w900') ||
      name.contains('900')) {
    return FontWeight.w900;
  }
  return null;
}

class DropdownFontOption {
  final String label;
  final FontWeight weight;
  DropdownFontOption({required this.label, required this.weight});
}

List<DropdownFontOption> standardFontOptions() {
  return [
    DropdownFontOption(label: 'Thin (100)', weight: FontWeight.w100),
    DropdownFontOption(label: 'ExtraLight (200)', weight: FontWeight.w200),
    DropdownFontOption(label: 'Light (300)', weight: FontWeight.w300),
    DropdownFontOption(label: 'Regular (400)', weight: FontWeight.w400),
    DropdownFontOption(label: 'Medium (500)', weight: FontWeight.w500),
    DropdownFontOption(label: 'SemiBold (600)', weight: FontWeight.w600),
    DropdownFontOption(label: 'Bold (700)', weight: FontWeight.w700),
    DropdownFontOption(label: 'ExtraBold (800)', weight: FontWeight.w800),
    DropdownFontOption(label: 'Black (900)', weight: FontWeight.w900),
  ];
}
