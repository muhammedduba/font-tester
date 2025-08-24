import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/show_color_picker_dialog_util.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';

class TestFontsManagerColorView extends StatelessWidget {
  const TestFontsManagerColorView({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<TestFontsBloc, TestFontsState>(
      listener: (context, state) {
        /// To show dialog for change color text
        if (state.showTextColorPicker) {
          showColorPickerDialogUtil(
            context: context,
            initialColor: state.textColor,
            isTextColor: true,
          );
        }

        /// To show dialog for change color background
        if (state.showBackgroundColorPicker) {
          showColorPickerDialogUtil(
            context: context,
            initialColor: state.backgroundColor,
            isTextColor: false,
          );
        }
      },
      builder: (context, state) {
        return Column(
          children: [
            /// Text Color row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Text Color text
                AppTextLayout(
                  AppStrings.fontColor.tr(),
                  fontWeight: FontWeight.bold,
                ),

                /// Text Color icon
                IconButton(
                  icon: Icon(Icons.format_color_text, color: state.textColor),
                  onPressed: () {
                    context.read<TestFontsBloc>().add(
                      OpenTextColorPickerEvent(),
                    );
                  },
                ),
              ],
            ),

            /// Background Color row
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                /// Back Ground Color text
                AppTextLayout(
                  AppStrings.backGroudColor.tr(),
                  fontWeight: FontWeight.bold,
                ),

                /// Back Ground Color icon
                IconButton(
                  icon: Icon(
                    Icons.format_color_fill,
                    color: state.backgroundColor == Colors.transparent
                        ? AppColorsTheme.gray03
                        : state.backgroundColor,
                  ),
                  onPressed: () {
                    context.read<TestFontsBloc>().add(
                      OpenBackgroundColorPickerEvent(),
                    );
                  },
                ),
              ],
            ),
          ],
        );
      },
    );
  }
}
