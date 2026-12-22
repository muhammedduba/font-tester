import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_colorpicker/flutter_colorpicker.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

/// Function to convert Hex to Color
Color? parseHexColor(String hexString) {
  try {
    final hexCode = hexString.replaceAll('#', '');
    return Color(int.parse('FF$hexCode', radix: 16));
  } catch (e) {
    return null;
  }
}

void showColorPickerDialogUtil({
  required BuildContext context,
  required Color initialColor,
  required bool isTextColor,
}) {
  Color selectedColor = initialColor;
  TextEditingController hexController = TextEditingController(
    text: colorToHex(initialColor, includeHashSign: false),
  );

  final bloc = context.read<TestFontsBloc>();

  showDialog(
    context: context,
    barrierColor: AppColorsTheme.ink.withValues(alpha: 0.25),
    builder: (dialogContext) => Builder(
      builder: (builderContext) {
        return AlertDialog(
          backgroundColor: AppColorsTheme.paperCard,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(28),
          ),

          /// Title Dialog
          title: Center(
            child: Text(
              isTextColor
                  ? AppStrings.selectColorText.tr()
                  : AppStrings.selectColorBackground.tr(),
              style: TextStyle(
                fontSize: AppDimensions.fontSize16.sp,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),

          /// Content dialog
          content: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                /// Picker Color
                ColorPicker(
                  pickerColor: initialColor,
                  pickerAreaHeightPercent: AppDimensions.height0_8,
                  onColorChanged: (color) {
                    selectedColor = color;
                    hexController.text = colorToHex(
                      color,
                      includeHashSign: false,
                    );

                    bloc.add(
                      isTextColor
                          ? ChangeTextColorEvent(textColor: selectedColor)
                          : ChangeBackgroundColorEvent(
                              backgroundColor: selectedColor,
                            ),
                    );
                  },
                ),

                /// Field Hex color
                TextField(
                  controller: hexController,
                  decoration: InputDecoration(prefixText: '#'),
                  onChanged: (value) {
                    final color = parseHexColor(value);
                    if (color != null &&
                        value.replaceAll('#', '').length == 6) {
                      selectedColor = color;
                    }
                  },
                ),
              ],
            ),
          ),

          /// Action button confirm and cancel
          actions: [
            /// Button cancel
            TextButton(
              child: Text(
                AppStrings.cancel.tr(),
                style: TextStyle(
                  color: AppColorsTheme.error,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontSize16.sp,
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);

                /// The picker previews live, so cancel puts the old color back
                bloc.add(
                  isTextColor
                      ? ChangeTextColorEvent(textColor: initialColor)
                      : ChangeBackgroundColorEvent(
                          backgroundColor: initialColor,
                        ),
                );
              },
            ),

            /// Button confirm
            TextButton(
              child: Text(
                AppStrings.ok.tr(),
                style: TextStyle(
                  color: AppColorsTheme.clayDeep,
                  fontWeight: FontWeight.w600,
                  fontSize: AppDimensions.fontSize16.sp,
                ),
              ),
              onPressed: () {
                Navigator.pop(dialogContext);
                bloc.add(
                  isTextColor
                      ? ChangeTextColorEvent(textColor: selectedColor)
                      : ChangeBackgroundColorEvent(
                          backgroundColor: selectedColor,
                        ),
                );
              },
            ),
          ],
        );
      },
    ),
  ).then((_) {
    /// Closed by a button or by tapping outside: either way the picker is gone
    bloc.add(CloseColorPickerEvent());
  });
}
