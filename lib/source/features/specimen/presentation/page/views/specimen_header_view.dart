import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';

/// The family name, flown in from the stage header, with its vital signs.
class SpecimenHeaderView extends StatelessWidget {
  const SpecimenHeaderView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        final style = state.isUploadedActive
            ? AppStrings.styleUploaded.tr()
            : state.selectedBuiltInFont.styleKey.tr();

        return Padding(
          padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Hero(
                tag: 'family-title',
                child: Material(
                  type: MaterialType.transparency,
                  child: Text(
                    state.displayFamilyName,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                    style: TextStyle(
                      fontFamily: state.fontFamily,
                      fontWeight: FontWeight.w700,
                      fontSize: 40,
                      height: 1.15,
                      color: AppColorsTheme.ink,
                    ),
                  ),
                ),
              ),
              const SizedBox(height: 8),
              AppStaggerLayout(
                index: 3,
                child: Wrap(
                  spacing: 8,
                  runSpacing: 6,
                  children: [
                    _Pill(text: style),
                    _Pill(
                      text: AppStrings.weightsCount.tr(
                        args: ['${state.availableWeights.length}'],
                      ),
                    ),
                    _Pill(
                      text: state.isUploadedActive
                          ? AppStrings.sourceUploaded.tr()
                          : AppStrings.sourceBuiltIn.tr(),
                      accent: true,
                    ),
                  ],
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _Pill extends StatelessWidget {
  final String text;
  final bool accent;

  const _Pill({required this.text, this.accent = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 5),
      decoration: BoxDecoration(
        color: accent ? AppColorsTheme.claySoft : AppColorsTheme.paperCard,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: accent ? AppColorsTheme.claySoft : AppColorsTheme.inkLine,
        ),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontFamily: AppFonts.iBMPlexSansArabic,
          fontSize: 12,
          fontWeight: FontWeight.w500,
          color: accent ? AppColorsTheme.clayDeep : AppColorsTheme.inkSoft,
        ),
      ),
    );
  }
}
