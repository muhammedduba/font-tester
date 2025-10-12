import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_alert_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:fonts_manager/source/layouts/app_button_layout.dart';

class TestFontsUploadView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsUploadView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final fontSize = constraints.maxWidth < AppConstants.deviceSize
        ? AppDimensions.fontSize15
        : AppDimensions.fontSize13;

    return BlocConsumer<TestFontsBloc, TestFontsState>(
      listenWhen: (previous, current) {
        return current.snackBarMessage != null &&
            current.snackBarMessage != previous.snackBarMessage;
      },
      listener: (context, state) {
        if (state.snackBarMessage != null) {
          AppAlertUtils.showSnackBar(context, state.snackBarMessage!);

          context.read<TestFontsBloc>().add(ClearSnackBarEvent());
        }
      },
      buildWhen: (previous, current) {
        return previous.uploadedFonts != current.uploadedFonts ||
            previous.uploadTargetWeight != current.uploadTargetWeight ||
            previous.fontFamily != current.fontFamily ||
            previous.fontWeight != current.fontWeight ||
            previous.sliderWeightValue != current.sliderWeightValue ||
            previous.stateApp != current.stateApp;
      },
      builder: (context, state) {
        return Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            /// Button upload font with dropdown to select weight
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(AppDimensions.radius08),
                border: Border.all(
                  color: AppColorsTheme.gray03.withValues(
                    alpha: AppConstants.opacity0_5,
                  ),
                ),
              ),
              child: Row(
                children: [
                  /// Button GetFont
                  AppButtonLayout(
                    fontSize: fontSize,
                    color: AppColorsTheme.primary,
                    radius: AppDimensions.radius08,
                    text: AppStrings.uploadFont.tr(),
                    onPressed: () {
                      context.read<TestFontsBloc>().add(UploadFontEvent());
                    },
                  ),

                  /// Drop down to select file
                  PopupMenuButton<FontWeight>(
                    onSelected: (weight) {
                      context.read<TestFontsBloc>().add(
                        SetUploadTargetWeightEvent(uploadTargetWeight: weight),
                      );
                    },
                    itemBuilder: (context) {
                      return [
                        PopupMenuItem(
                          value: null,
                          child: Text(AppStrings.autoWithoutSelect.tr()),
                        ),
                        ...standardFontOptions().map((option) {
                          return PopupMenuItem(
                            value: option.weight,
                            child: Text(option.label),
                          );
                        }),
                      ];
                    },
                    child: Container(
                      padding: EdgeInsets.symmetric(
                        horizontal: AppDimensions.paddingOrMargin12,
                      ),
                      child: Row(
                        children: [
                          /// Title DropDown
                          Text(
                            state.uploadTargetWeight == null
                                ? AppStrings.uploadAuto.tr()
                                : '${AppStrings.upload} ${fontWeightLabel(state.uploadTargetWeight!)}',
                          ),

                          /// Space
                          const SizedBox(width: AppDimensions.paddingOrMargin4),

                          /// Icon DropDown
                          const Icon(Icons.arrow_drop_down),
                        ],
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
