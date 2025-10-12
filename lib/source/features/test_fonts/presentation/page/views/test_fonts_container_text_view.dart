import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';

import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_text_field_simple_layout.dart';

class TestFontsContainerTextView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsContainerTextView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = constraints.maxWidth < AppConstants.deviceSize;
    final padding = isSmallScreen
        ? AppDimensions.paddingOrMargin16
        : AppDimensions.paddingOrMargin60;

    final isMobileOrWeb =
        Theme.of(context).platform == TargetPlatform.android ||
        Theme.of(context).platform == TargetPlatform.iOS;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding, vertical: padding),
      child: SingleChildScrollView(
        child: BlocBuilder<TestFontsBloc, TestFontsState>(
          builder: (context, state) {
            return Column(
              children: [
                Container(
                  /// To manage width and height container text
                  constraints: BoxConstraints.loose(
                    isSmallScreen
                        ? Size(
                            double.infinity,
                            AppConstants.highContainerTextMobile,
                          )
                        : Size(
                            double.infinity,
                            AppConstants.highContainerTextDesktop,
                          ),
                  ),

                  /// To make border and radius for container
                  decoration: BoxDecoration(
                    border: Border.all(color: AppColorsTheme.gray03),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radius12),
                    ),
                  ),

                  /// Scroll text if flow
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.all(
                        AppDimensions.paddingOrMargin16,
                      ),
                      child: Text(
                        softWrap: true,
                        state.previewText,
                        overflow: TextOverflow.clip,
                        textAlign: TextAlign.end,
                        style: TextStyle(
                          color: state.textColor,
                          fontSize: state.fontSize,
                          fontWeight: state.fontWeight,
                          fontFamily: state.fontFamily,
                          backgroundColor: state.backgroundColor,
                          fontStyle: state.isItalic
                              ? FontStyle.italic
                              : FontStyle.normal,
                        ),
                      ),
                    ),
                  ),
                ),

                /// if platform is web or desktop
                if (!isMobileOrWeb) ...[
                  /// Space
                  SizedBox(height: AppDimensions.paddingOrMargin16),

                  /// Text Field
                  AppTextFieldSimpleLayout(
                    title: AppStrings.pleaseEnterNewText.tr(),
                    hintText: AppStrings.typeTextHere.tr(),
                    textController: state.textController,
                    suffixIconData: Icons.send,
                    maxLines: 6,
                    minLines: 4,
                    onSuffixIconTap: () {
                      final text = state.textController?.text;

                      context.read<TestFontsBloc>().add(
                        ChangePreviewTextEvent(newText: text!),
                      );

                      state.textController?.clear();
                    },
                  ),
                ],
              ],
            );
          },
        ),
      ),
    );
  }
}
