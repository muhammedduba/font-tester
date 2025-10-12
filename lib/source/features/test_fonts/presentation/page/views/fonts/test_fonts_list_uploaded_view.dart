import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_assets.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';

class TestFontsListUploadedView extends StatelessWidget {
  const TestFontsListUploadedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,

      /// To make border and radius for container
      decoration: BoxDecoration(
        border: Border.all(color: AppColorsTheme.gray03),
        borderRadius: BorderRadius.all(
          Radius.circular(AppDimensions.radius12),
        ),
      ),

      child: BlocBuilder<TestFontsBloc, TestFontsState>(
        // bloc: parentContext.read<TestFontsBloc>(),
        builder: (dialogContext, state) {
          /// If don't have data
          if (state.uploadedFonts.isEmpty) {
            return Padding(
              padding:   EdgeInsets.symmetric(vertical: AppDimensions.paddingOrMargin16,),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  /// Image no font
                  SvgPicture.asset(
                    AppAssets.noFonts,
                    width: AppDimensions.width350,
                  ),

                  /// Space
                  SizedBox(
                    height: AppDimensions.paddingOrMargin32,
                  ),

                  /// Text title no data
                  Text(AppStrings.noUploadedFonts.tr()),
                ],
              ),
            );
          }

          /// List fonts selected
          return SizedBox(
            width: double.maxFinite,
            height: AppDimensions.height300,
            child: ListView.separated(
              padding: EdgeInsets.all(AppDimensions.paddingOrMargin16,),
              itemCount: state.uploadedFonts.length,

              /// Space between card
              separatorBuilder: (context, index) {
                return const SizedBox(
                  height: AppDimensions.paddingOrMargin12,
                );
              },

              /// Card of list
              itemBuilder: (context, index) {
                final fonts = state.uploadedFonts[index];

                return Container(
                  decoration: BoxDecoration(
                    color: AppColorsTheme.gray02.withValues(
                      alpha: AppConstants.opacity0_3,
                    ),
                    borderRadius: BorderRadius.all(
                      Radius.circular(AppDimensions.radius16),
                    ),
                  ),
                  child: ListTile(
                    title: Text(fonts.fileName),
                    subtitle: Text(
                      fontWeightLabel(fonts.weight),
                    ),

                    /// Icon delete
                    trailing: IconButton(
                      icon: Icon(
                        Icons.delete,
                        color: AppColorsTheme.error,
                      ),
                      onPressed: () {
                        context.read<TestFontsBloc>().add(
                          RemoveUploadedFontEvent(
                            familyName: fonts.familyName,
                          ),
                        );
                      },
                    ),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}
