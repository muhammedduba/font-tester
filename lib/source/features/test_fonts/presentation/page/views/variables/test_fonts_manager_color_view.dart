import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/show_color_picker_dialog_util.dart';
import 'package:fonts_manager/source/layouts/app_spring_button_layout.dart';

class TestFontsManagerColorView extends StatelessWidget {
  const TestFontsManagerColorView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TestFontsBloc, TestFontsState>(
      /// Open the picker only on the moment the flag turns on
      listenWhen: (p, c) =>
          (!p.showTextColorPicker && c.showTextColorPicker) ||
          (!p.showBackgroundColorPicker && c.showBackgroundColorPicker),
      listener: (context, state) {
        if (state.showTextColorPicker) {
          showColorPickerDialogUtil(
            context: context,
            initialColor: state.textColor,
            isTextColor: true,
          );
        } else if (state.showBackgroundColorPicker) {
          showColorPickerDialogUtil(
            context: context,
            initialColor: state.backgroundColor == Colors.transparent
                ? AppColorsTheme.paperCard
                : state.backgroundColor,
            isTextColor: false,
          );
        }
      },
      buildWhen: (p, c) =>
          p.textColor != c.textColor || p.backgroundColor != c.backgroundColor,
      builder: (context, state) {
        final bloc = context.read<TestFontsBloc>();

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            _SwatchRow(
              title: AppStrings.fontColor.tr(),
              colors: AppColorsTheme.textSwatches,
              selected: state.textColor,
              onSelected: (c) => bloc.add(ChangeTextColorEvent(textColor: c)),
              onCustom: () => bloc.add(OpenTextColorPickerEvent()),
            ),
            const SizedBox(height: 10),
            _SwatchRow(
              title: AppStrings.backGroudColor.tr(),
              colors: AppColorsTheme.backgroundSwatches,
              selected: state.backgroundColor,
              onSelected: (c) =>
                  bloc.add(ChangeBackgroundColorEvent(backgroundColor: c)),
              onCustom: () => bloc.add(OpenBackgroundColorPickerEvent()),
            ),
          ],
        );
      },
    );
  }
}

class _SwatchRow extends StatelessWidget {
  final String title;
  final List<Color> colors;
  final Color selected;
  final ValueChanged<Color> onSelected;
  final VoidCallback onCustom;

  const _SwatchRow({
    required this.title,
    required this.colors,
    required this.selected,
    required this.onSelected,
    required this.onCustom,
  });

  @override
  Widget build(BuildContext context) {
    final isCustom = !colors.contains(selected);

    return Column(
      mainAxisSize: MainAxisSize.min,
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
        const SizedBox(height: 6),
        SizedBox(
          height: 40,
          child: ListView(
            scrollDirection: Axis.horizontal,
            clipBehavior: Clip.none,
            children: [
              for (final color in colors)
                _Swatch(
                  color: color,
                  selected: color == selected,
                  onTap: () => onSelected(color),
                ),
              _Swatch(
                color: isCustom ? selected : null,
                selected: isCustom,
                onTap: onCustom,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class _Swatch extends StatelessWidget {
  /// Null draws the rainbow "custom" swatch
  final Color? color;
  final bool selected;
  final VoidCallback onTap;

  const _Swatch({
    required this.color,
    required this.selected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isTransparent = color == Colors.transparent;

    return Padding(
      padding: const EdgeInsetsDirectional.only(end: 8),
      child: AppSpringButtonLayout(
        onTap: onTap,
        pressedScale: 0.8,
        child: AnimatedContainer(
          duration: AppMotion.medium,
          curve: AppMotion.land,
          width: 40,
          height: 40,
          padding: EdgeInsets.all(selected ? 4 : 0),
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: selected ? AppColorsTheme.clay : AppColorsTheme.inkLine,
              width: selected ? 2 : 1,
            ),
          ),
          child: Container(
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color == null || isTransparent ? null : color,
              gradient: color == null
                  ? const SweepGradient(
                      colors: [
                        Colors.red,
                        Colors.orange,
                        Colors.yellow,
                        Colors.green,
                        Colors.blue,
                        Colors.purple,
                        Colors.red,
                      ],
                    )
                  : null,
            ),
            child: isTransparent
                ? const Icon(
                    Icons.block_rounded,
                    size: 18,
                    color: AppColorsTheme.inkMuted,
                  )
                : null,
          ),
        ),
      ),
    );
  }
}
