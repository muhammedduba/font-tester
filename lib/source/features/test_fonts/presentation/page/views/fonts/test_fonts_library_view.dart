import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/built_in_fonts_utils.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';

/// Horizontal shelf of font cards: your uploaded family first, then the
/// built-in library. Each card shows the font speaking for itself.
class TestFontsLibraryView extends StatelessWidget {
  const TestFontsLibraryView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      buildWhen: (p, c) =>
          p.fontSource != c.fontSource ||
          p.selectedBuiltInFont != c.selectedBuiltInFont ||
          p.uploadedFonts != c.uploadedFonts ||
          p.fontFamily != c.fontFamily,
      builder: (context, state) {
        final hasUploaded = state.uploadedFonts.isNotEmpty;
        final count = BuiltInFonts.all.length + (hasUploaded ? 1 : 0);

        return SizedBox(
          height: 96,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            itemCount: count,
            separatorBuilder: (_, _) => const SizedBox(width: 10),
            itemBuilder: (context, index) {
              if (hasUploaded && index == 0) {
                final family = state.uploadedFonts.last.familyName;
                return AppStaggerLayout(
                  index: 0,
                  child: _FontCard(
                    family: family,
                    name: AppStrings.myFonts.tr(),
                    caption: state.uploadedFonts.last.displayName,
                    selected: state.isUploadedActive,
                    accent: true,
                    onTap: () => context.read<TestFontsBloc>().add(
                      SelectUploadedSourceEvent(),
                    ),
                  ),
                );
              }

              final font = BuiltInFonts.all[index - (hasUploaded ? 1 : 0)];
              return AppStaggerLayout(
                index: index,
                child: _FontCard(
                  family: font.family,
                  name: font.displayName,
                  caption: font.styleKey.tr(),
                  selected:
                      !state.isUploadedActive &&
                      state.selectedBuiltInFont == font,
                  onTap: () => context.read<TestFontsBloc>().add(
                    SelectBuiltInFontEvent(font: font),
                  ),
                ),
              );
            },
          ),
        );
      },
    );
  }
}

class _FontCard extends StatelessWidget {
  final String family;
  final String name;
  final String caption;
  final bool selected;
  final bool accent;
  final VoidCallback onTap;

  const _FontCard({
    required this.family,
    required this.name,
    required this.caption,
    required this.selected,
    required this.onTap,
    this.accent = false,
  });

  @override
  Widget build(BuildContext context) {
    return AppSpringButtonLayout(
      onTap: onTap,
      child: AnimatedContainer(
        duration: AppMotion.medium,
        curve: AppMotion.emphasized,
        width: 124,
        padding: const EdgeInsets.fromLTRB(12, 10, 12, 10),
        decoration: BoxDecoration(
          color: selected
              ? AppColorsTheme.ink
              : (accent ? AppColorsTheme.claySoft : AppColorsTheme.paperCard),
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: selected ? AppColorsTheme.ink : AppColorsTheme.inkLine,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Align(
                alignment: AlignmentDirectional.centerStart,
                child: Text(
                  'أبجد Aa',
                  maxLines: 1,
                  overflow: TextOverflow.fade,
                  softWrap: false,
                  style: TextStyle(
                    fontFamily: family,
                    fontSize: 22,
                    height: 1.2,
                    color: selected ? Colors.white : AppColorsTheme.ink,
                  ),
                ),
              ),
            ),
            Text(
              name,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                fontSize: 12,
                fontWeight: FontWeight.w600,
                color: selected ? Colors.white : AppColorsTheme.ink,
              ),
            ),
            Text(
              caption,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                fontSize: 10.5,
                color: selected ? Colors.white70 : AppColorsTheme.inkMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
