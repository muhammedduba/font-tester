import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_glass_layout.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

/// A small pill that melts open into a writing card.
///
/// Closed, it says "write your text". Tapped, the same surface stretches to
/// full width and grows a text field plus ready-made samples. Sending folds it
/// back into the pill while the new text develops on the stage.
class TestFontsComposerView extends StatefulWidget {
  const TestFontsComposerView({super.key});

  @override
  State<TestFontsComposerView> createState() => _TestFontsComposerViewState();
}

class _TestFontsComposerViewState extends State<TestFontsComposerView> {
  bool _open = false;
  final FocusNode _focus = FocusNode();

  static const List<(String, String)> _presets = [
    (AppStrings.presetArabic, AppConstants.pangramArabic),
    (AppStrings.presetLatin, AppConstants.pangramLatin),
    (AppStrings.presetPoem, AppConstants.poemArabic),
    (AppStrings.presetDigits, AppConstants.digitsSample),
    (AppStrings.presetQuran, AppConstants.fakeText),
  ];

  void _toggle(bool open) {
    setState(() => _open = open);
    if (open) {
      Future.delayed(AppMotion.medium, () {
        if (mounted && _open) _focus.requestFocus();
      });
    } else {
      _focus.unfocus();
    }
  }

  void _send(BuildContext context, String text) {
    context.read<TestFontsBloc>().add(ChangePreviewTextEvent(newText: text));
    _toggle(false);
  }

  @override
  void dispose() {
    _focus.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final controller = context.read<TestFontsBloc>().state.textController;

    return Align(
      alignment: AlignmentDirectional.bottomStart,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return AnimatedContainer(
            duration: AppMotion.slow,
            curve: AppMotion.emphasized,
            width: _open ? constraints.maxWidth : 176,
            child: AppGlassLayout(
              borderRadius: BorderRadius.circular(_open ? 26 : 24),
              tint: _open
                  ? AppColorsTheme.paperCard.withValues(alpha: 0.94)
                  : AppColorsTheme.glassWhite,
              child: AnimatedSize(
                duration: AppMotion.slow,
                curve: AppMotion.emphasized,
                alignment: AlignmentDirectional.bottomStart,
                child: AnimatedSwitcher(
                  duration: AppMotion.medium,
                  switchInCurve: const Interval(0.3, 1, curve: Curves.easeOut),
                  switchOutCurve: Curves.easeIn,
                  transitionBuilder: (child, animation) => FadeTransition(
                    opacity: animation,
                    child: ScaleTransition(
                      alignment: AlignmentDirectional.bottomStart.resolve(
                        Directionality.of(context),
                      ),
                      scale: Tween(begin: 0.96, end: 1.0).animate(animation),
                      child: child,
                    ),
                  ),
                  child: _open
                      ? _buildOpen(context, controller)
                      : _buildClosed(context),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildClosed(BuildContext context) {
    return AppSpringButtonLayout(
      key: const ValueKey('closed'),
      onTap: () => _toggle(true),
      child: SizedBox(
        height: 48,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(
              Icons.edit_outlined,
              size: 18,
              color: AppColorsTheme.ink,
            ),
            const SizedBox(width: 8),
            Flexible(
              child: Text(
                AppStrings.writeText.tr(),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: const TextStyle(
                  fontFamily: AppFonts.iBMPlexSansArabic,
                  fontWeight: FontWeight.w500,
                  fontSize: 14,
                  color: AppColorsTheme.ink,
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOpen(BuildContext context, TextEditingController? controller) {
    return Padding(
      key: const ValueKey('open'),
      padding: const EdgeInsets.fromLTRB(14, 12, 14, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// Samples
          SizedBox(
            height: 34,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              itemCount: _presets.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final preset = _presets[index];
                return AppSpringButtonLayout(
                  onTap: () => _send(context, preset.$2),
                  child: Container(
                    padding: const EdgeInsets.symmetric(horizontal: 14),
                    alignment: Alignment.center,
                    decoration: BoxDecoration(
                      color: AppColorsTheme.paperDeep,
                      borderRadius: BorderRadius.circular(17),
                    ),
                    child: Text(
                      preset.$1.tr(),
                      style: const TextStyle(
                        fontFamily: AppFonts.iBMPlexSansArabic,
                        fontSize: 13,
                        color: AppColorsTheme.inkSoft,
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          const SizedBox(height: 10),

          /// Field + actions
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              AppSpringButtonLayout(
                onTap: () => _toggle(false),
                child: const SizedBox(
                  width: 40,
                  height: 40,
                  child: Icon(
                    Icons.close_rounded,
                    color: AppColorsTheme.inkSoft,
                  ),
                ),
              ),
              const SizedBox(width: 6),
              Expanded(
                child: TextField(
                  controller: controller,
                  focusNode: _focus,
                  minLines: 1,
                  maxLines: 4,
                  textInputAction: TextInputAction.newline,
                  style: const TextStyle(
                    fontFamily: AppFonts.iBMPlexSansArabic,
                    fontSize: 15,
                    color: AppColorsTheme.ink,
                  ),
                  cursorColor: AppColorsTheme.clay,
                  decoration: InputDecoration(
                    isDense: true,
                    hintText: AppStrings.typeTextHere.tr(),
                    hintStyle: const TextStyle(color: AppColorsTheme.inkMuted),
                    filled: true,
                    fillColor: AppColorsTheme.paper,
                    contentPadding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 11,
                    ),
                    border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(20),
                      borderSide: BorderSide.none,
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 8),
              AppSpringButtonLayout(
                onTap: () {
                  final text = controller?.text ?? '';
                  if (text.trim().isEmpty) return;
                  _send(context, text);
                  controller?.clear();
                },
                child: Container(
                  width: 40,
                  height: 40,
                  decoration: const BoxDecoration(
                    color: AppColorsTheme.clay,
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.arrow_upward_rounded,
                    color: Colors.white,
                    size: 20,
                  ),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}
