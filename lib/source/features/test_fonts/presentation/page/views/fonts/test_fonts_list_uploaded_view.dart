import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_assets.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';

/// Uploaded files as chips (name + weight). Each chip pops in, and leaves
/// by shrinking into nothing when deleted.
class TestFontsListUploadedView extends StatelessWidget {
  const TestFontsListUploadedView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TestFontsBloc, TestFontsState>(
      buildWhen: (p, c) => p.uploadedFonts != c.uploadedFonts,
      builder: (context, state) {
        return AnimatedSize(
          duration: AppMotion.slow,
          curve: AppMotion.emphasized,
          alignment: Alignment.topCenter,
          child: Padding(
            padding: const EdgeInsets.only(top: 12),
            child: state.uploadedFonts.isEmpty
                ? _EmptyHint()
                : Wrap(
                    spacing: 8,
                    runSpacing: 8,
                    children: [
                      for (var i = 0; i < state.uploadedFonts.length; i++)
                        AppStaggerLayout(
                          key: ValueKey(state.uploadedFonts[i].familyName),
                          index: i,
                          child: _FileChip(font: state.uploadedFonts[i]),
                        ),
                    ],
                  ),
          ),
        );
      },
    );
  }
}

class _EmptyHint extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(AppAssets.noFonts, width: 44, height: 44),
        const SizedBox(width: 12),
        Expanded(
          child: Text(
            AppStrings.noUploadedFonts.tr(),
            style: const TextStyle(
              fontFamily: AppFonts.iBMPlexSansArabic,
              fontSize: 12,
              height: 1.4,
              color: AppColorsTheme.inkMuted,
            ),
          ),
        ),
      ],
    );
  }
}

class _FileChip extends StatefulWidget {
  final UploadedFont font;

  const _FileChip({required this.font});

  @override
  State<_FileChip> createState() => _FileChipState();
}

class _FileChipState extends State<_FileChip> {
  bool _leaving = false;

  @override
  Widget build(BuildContext context) {
    return AnimatedScale(
      scale: _leaving ? 0 : 1,
      duration: AppMotion.medium,
      curve: AppMotion.exit,
      onEnd: () {
        if (_leaving) {
          context.read<TestFontsBloc>().add(
            RemoveUploadedFontEvent(familyName: widget.font.familyName),
          );
        }
      },
      child: Container(
        padding: const EdgeInsetsDirectional.fromSTEB(12, 6, 6, 6),
        decoration: BoxDecoration(
          color: AppColorsTheme.paperCard,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(color: AppColorsTheme.inkLine),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              'Aa',
              style: TextStyle(
                fontFamily: widget.font.familyName,
                fontSize: 16,
                color: AppColorsTheme.ink,
              ),
            ),
            const SizedBox(width: 8),
            ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 140),
              child: Text(
                widget.font.fileName,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: AppFonts.iBMPlexSansArabic,
                  fontSize: 12,
                  color: AppColorsTheme.inkSoft,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
              decoration: BoxDecoration(
                color: AppColorsTheme.claySoft,
                borderRadius: BorderRadius.circular(8),
              ),
              child: Text(
                '${fontWeightToSliderValue(widget.font.weight).round()}',
                style: const TextStyle(
                  fontFamily: AppFonts.iBMPlexSansArabic,
                  fontSize: 11,
                  fontWeight: FontWeight.w600,
                  color: AppColorsTheme.clayDeep,
                ),
              ),
            ),
            AppSpringButtonLayout(
              onTap: () => setState(() => _leaving = true),
              child: const Padding(
                padding: EdgeInsets.all(4),
                child: Icon(
                  Icons.close_rounded,
                  size: 16,
                  color: AppColorsTheme.inkMuted,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
