import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_text_direction_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/specimen/presentation/utils/glyph_sets_utils.dart';

/// How the glyph behaves among others.
///
/// Arabic letters show their four contextual forms (forced with a zero width
/// joiner, U+200D). Latin letters show their case pair. Everything also gets
/// the typographer's spacing test: the glyph between H and O, n and o.
class GlyphFormsView extends StatelessWidget {
  final String glyph;
  final bool isArabic;
  final TextStyle style;

  const GlyphFormsView({
    super.key,
    required this.glyph,
    required this.isArabic,
    required this.style,
  });

  static const String _zwj = '\u200D';

  @override
  Widget build(BuildContext context) {
    final List<(String, String)> cells;
    final String title;

    if (isArabic) {
      title = AppStrings.contextualForms.tr();
      final joining = !arabicNonJoining.contains(glyph);
      cells = [
        (AppStrings.isolated.tr(), glyph),
        (AppStrings.finalForm.tr(), '$_zwj$glyph'),
        if (joining) (AppStrings.medial.tr(), '$_zwj$glyph$_zwj'),
        if (joining) (AppStrings.initial.tr(), '$glyph$_zwj'),
      ];
    } else if (glyph.toUpperCase() != glyph.toLowerCase()) {
      title = AppStrings.casePair.tr();
      cells = [
        ('Upper', glyph.toUpperCase()),
        ('Lower', glyph.toLowerCase()),
        ('Aa', '${glyph.toUpperCase()}${glyph.toLowerCase()}'),
      ];
    } else {
      title = AppStrings.inWords.tr();
      cells = [('HOH', 'H${glyph}O'), ('non', 'n${glyph}o')];
    }

    final spacing = isArabic
        ? 'ـ$glyphـ  ب$glyphب  ه$glyphه'
        : 'HH${glyph}HH  OO${glyph}OO  nn${glyph}nn';

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: const TextStyle(
            fontFamily: AppFonts.iBMPlexSansArabic,
            fontWeight: FontWeight.w600,
            fontSize: 13,
            color: AppColorsTheme.inkSoft,
          ),
        ),
        const SizedBox(height: 8),
        Row(
          children: [
            for (final cell in cells)
              Expanded(
                child: Container(
                  height: 96,
                  margin: const EdgeInsetsDirectional.only(end: 8),
                  decoration: BoxDecoration(
                    color: AppColorsTheme.paperCard,
                    borderRadius: BorderRadius.circular(20),
                    border: Border.all(color: AppColorsTheme.inkLine),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          cell.$2,
                          textDirection: detectTextDirection(cell.$2),
                          style: style.copyWith(fontSize: 40, height: 1.3),
                        ),
                      ),
                      Text(
                        cell.$1,
                        style: const TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 11,
                          color: AppColorsTheme.inkMuted,
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 12),

        /// Spacing test
        Container(
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: AppColorsTheme.paperDeep.withValues(alpha: 0.6),
            borderRadius: BorderRadius.circular(20),
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: Text(
              spacing,
              textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
              style: style.copyWith(fontSize: 30, height: 1.4),
            ),
          ),
        ),
      ],
    );
  }
}
