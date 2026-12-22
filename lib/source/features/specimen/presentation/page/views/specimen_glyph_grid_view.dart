import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/routes/app_routes.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/features/specimen/presentation/bloc/specimen_bloc.dart';
import 'package:fonts_manager/source/features/specimen/presentation/utils/glyph_sets_utils.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';
import 'package:go_router/go_router.dart';

/// Every glyph of a set as tiles that tip in like dominoes, diagonal by
/// diagonal. A tile flies open into the glyph inspector.
class SpecimenGlyphGridView extends StatelessWidget {
  const SpecimenGlyphGridView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SpecimenBloc, SpecimenState>(
      builder: (context, specimen) {
        final set = GlyphSets.at(specimen.glyphSetIndex);

        return Column(
          children: [
            /// Sets
            SizedBox(
              height: 36,
              child: ListView.separated(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                scrollDirection: Axis.horizontal,
                itemCount: GlyphSets.all.length,
                separatorBuilder: (_, _) => const SizedBox(width: 8),
                itemBuilder: (context, index) {
                  final selected = index == specimen.glyphSetIndex;
                  return AppSpringButtonLayout(
                    onTap: () => context.read<SpecimenBloc>().add(
                      ChangeGlyphSetEvent(glyphSetIndex: index),
                    ),
                    child: AnimatedContainer(
                      duration: AppMotion.medium,
                      curve: AppMotion.emphasized,
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      alignment: Alignment.center,
                      decoration: BoxDecoration(
                        color: selected
                            ? AppColorsTheme.ink
                            : AppColorsTheme.paperCard,
                        borderRadius: BorderRadius.circular(18),
                        border: Border.all(
                          color: selected
                              ? AppColorsTheme.ink
                              : AppColorsTheme.inkLine,
                        ),
                      ),
                      child: Text(
                        GlyphSets.all[index].titleKey.tr(),
                        style: TextStyle(
                          fontFamily: AppFonts.iBMPlexSansArabic,
                          fontSize: 13,
                          fontWeight: FontWeight.w500,
                          color: selected
                              ? Colors.white
                              : AppColorsTheme.inkSoft,
                        ),
                      ),
                    ),
                  );
                },
              ),
            ),
            const SizedBox(height: 12),

            /// Grid
            Expanded(
              child: BlocBuilder<TestFontsBloc, TestFontsState>(
                buildWhen: (p, c) =>
                    p.fontFamily != c.fontFamily ||
                    p.fontWeight != c.fontWeight ||
                    p.isItalic != c.isItalic,
                builder: (context, state) {
                  return LayoutBuilder(
                    builder: (context, constraints) {
                      final columns = (constraints.maxWidth / 76).floor().clamp(
                        4,
                        12,
                      );

                      return GridView.builder(
                        key: ValueKey(specimen.glyphSetIndex),
                        padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: columns,
                          mainAxisSpacing: 10,
                          crossAxisSpacing: 10,
                        ),
                        itemCount: set.glyphs.length,
                        itemBuilder: (context, index) {
                          final glyph = set.glyphs[index];
                          final row = index ~/ columns;
                          final column = index % columns;

                          return AppStaggerLayout(
                            index: row + column,
                            stepMs: 35,
                            rise: 22,
                            child: AppSpringButtonLayout(
                              pressedScale: 0.88,
                              onTap: () => context.push(
                                AppRoutes.glyphPath(
                                  set: specimen.glyphSetIndex,
                                  index: index,
                                ),
                              ),
                              child: Hero(
                                tag: 'glyph-${specimen.glyphSetIndex}-$index',
                                child: _GlyphTile(glyph: glyph, state: state),
                              ),
                            ),
                          );
                        },
                      );
                    },
                  );
                },
              ),
            ),
          ],
        );
      },
    );
  }
}

class _GlyphTile extends StatelessWidget {
  final String glyph;
  final TestFontsState state;

  const _GlyphTile({required this.glyph, required this.state});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColorsTheme.paperCard,
      borderRadius: BorderRadius.circular(18),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColorsTheme.inkLine),
        ),
        alignment: Alignment.center,
        child: FittedBox(
          fit: BoxFit.scaleDown,
          child: Padding(
            padding: const EdgeInsets.all(6),
            child: Text(
              glyph,
              style: TextStyle(
                fontFamily: state.fontFamily,
                fontWeight: state.fontWeight,
                fontStyle: state.isItalic ? FontStyle.italic : FontStyle.normal,
                fontSize: 30,
                height: 1.2,
                color: AppColorsTheme.ink,
              ),
            ),
          ),
        ),
      ),
    );
  }
}
