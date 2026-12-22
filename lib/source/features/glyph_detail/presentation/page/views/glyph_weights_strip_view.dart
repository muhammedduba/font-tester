import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// The same glyph in every weight of the font, side by side.
class GlyphWeightsStripView extends StatelessWidget {
  final String glyph;
  final List<FontWeight> weights;
  final FontWeight selected;
  final String? Function(FontWeight weight) familyFor;
  final bool italic;
  final ValueChanged<FontWeight> onSelected;

  const GlyphWeightsStripView({
    super.key,
    required this.glyph,
    required this.weights,
    required this.selected,
    required this.familyFor,
    required this.italic,
    required this.onSelected,
  });

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 84,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none,
        itemCount: weights.length,
        separatorBuilder: (_, _) => const SizedBox(width: 8),
        itemBuilder: (context, index) {
          final weight = weights[index];
          final active = weight == selected;

          return AppSpringButtonLayout(
            onTap: () => onSelected(weight),
            child: AnimatedContainer(
              duration: AppMotion.medium,
              curve: AppMotion.emphasized,
              width: 64,
              decoration: BoxDecoration(
                color: active ? AppColorsTheme.ink : AppColorsTheme.paperCard,
                borderRadius: BorderRadius.circular(18),
                border: Border.all(
                  color: active ? AppColorsTheme.ink : AppColorsTheme.inkLine,
                ),
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  FittedBox(
                    fit: BoxFit.scaleDown,
                    child: Text(
                      glyph,
                      style: TextStyle(
                        fontFamily: familyFor(weight),
                        fontWeight: weight,
                        fontStyle: italic ? FontStyle.italic : FontStyle.normal,
                        fontSize: 30,
                        height: 1.2,
                        color: active ? Colors.white : AppColorsTheme.ink,
                      ),
                    ),
                  ),
                  Text(
                    '${fontWeightToSliderValue(weight).round()}',
                    style: TextStyle(
                      fontFamily: AppFonts.iBMPlexSansArabic,
                      fontSize: 10.5,
                      color: active ? Colors.white70 : AppColorsTheme.inkMuted,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
