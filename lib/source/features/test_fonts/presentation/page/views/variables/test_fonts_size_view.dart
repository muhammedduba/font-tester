import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class TestFontsSizeView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsSizeView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSizeText = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize15.sp
        : AppDimensions.fontSize13.sp;

    return BlocBuilder<TestFontsBloc, TestFontsState>(
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Font size text
            AppTextLayout(
              AppStrings.fontSizeText.tr(),
              fontWeight: FontWeight.bold,
            ),

            /// Font size container
            Container(
              height: AppDimensions.height38,
              decoration: BoxDecoration(
                border: Border.all(color: AppColorsTheme.gray03),
                borderRadius: BorderRadius.all(
                  Radius.circular(AppDimensions.radius08),
                ),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  /// Button to increase font size
                  SizedBox(
                    width: AppDimensions.width40,
                    height: AppDimensions.height35,
                    child: Padding(
                      padding: EdgeInsets.only(
                        left: AppDimensions.paddingOrMargin8,
                      ),
                      child: IconButton(
                        icon: Icon(Icons.add, size: AppDimensions.iconSize20),
                        onPressed: () {
                          context.read<TestFontsBloc>().add(
                            IncreaseFontSizeEvent(),
                          );
                        },
                      ),
                    ),
                  ),

                  /// Divider
                  const VerticalDivider(color: AppColorsTheme.gray03),

                  /// PopupMenuButton for select font size
                  PopupMenuButton<double>(
                    initialValue: state.fontSize,
                    onSelected: (value) {
                      context.read<TestFontsBloc>().add(
                        ChangeFontSizeEvent(fontSize: value),
                      );
                    },
                    itemBuilder: (context) {
                      return AppConstants.fontSizesPopupMenuButton.map((size) {
                        return PopupMenuItem<double>(
                          value: size,
                          child: Text(
                            size.toStringAsFixed(AppDimensions.zeroInt),
                          ),
                        );
                      }).toList();
                    },

                    /// Text PopupMenuButton
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        vertical: AppDimensions.paddingOrMargin6,
                        horizontal: AppDimensions.paddingOrMargin10,
                      ),
                      child: Text(
                        state.fontSize.toStringAsFixed(AppDimensions.zeroInt),
                        style: TextStyle(fontSize: fontSizeText),
                      ),
                    ),
                  ),

                  /// Divider
                  const VerticalDivider(color: AppColorsTheme.gray03),

                  /// Button to decrease font size
                  SizedBox(
                    width: AppDimensions.width40,
                    height: AppDimensions.height35,
                    child: Padding(
                      padding: EdgeInsets.only(
                        right: AppDimensions.paddingOrMargin4,
                      ),
                      child: IconButton(
                        icon: Icon(
                          Icons.remove,
                          size: AppDimensions.iconSize20,
                        ),
                        onPressed: () {
                          context.read<TestFontsBloc>().add(
                            DecreaseFontSizeEvent(),
                          );
                        },
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        );
      },
    );
  }
}
