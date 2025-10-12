import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_list_uploaded_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_reset_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_upload_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_manager_color_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_italic_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_reset_variables_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_size_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_weight_view.dart';

class TestFontsManagerView extends StatelessWidget {
  final BoxConstraints constraints;

  const TestFontsManagerView({super.key, required this.constraints});

  @override
  Widget build(BuildContext context) {
    final isSmallScreen = constraints.maxWidth < AppConstants.deviceSize;
    final padding = isSmallScreen
        ? AppDimensions.paddingOrMargin16
        : AppDimensions.paddingOrMargin16;

    final spacing = isSmallScreen
        ? AppDimensions.paddingOrMargin8
        : AppDimensions.paddingOrMargin16;

    return Padding(
      padding: EdgeInsets.symmetric(vertical: padding, horizontal: padding),
      child: Container(
        constraints: BoxConstraints(
          maxWidth: isSmallScreen
              ? constraints.maxWidth
              : AppConstants.maximumFontSize,
        ),
        decoration: BoxDecoration(
          color: AppColorsTheme.white01,
          borderRadius: BorderRadius.circular(AppDimensions.radius10),
          boxShadow: [
            BoxShadow(
              color: AppColorsTheme.gray03,
              offset: AppConstants.offset02,
              blurRadius: AppDimensions.radius08,
            ),
          ],
        ),
        padding: EdgeInsets.all(padding * AppDimensions.paddingOrMargin2),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Button reset
            TestFontsResetView(constraints: constraints),

            /// Space
            SizedBox(height: spacing),

            /// Buttons Font
            TestFontsUploadView(constraints: constraints),

            /// Space
            SizedBox(height: spacing),

            /// List fonts uploaded
            TestFontsListUploadedView(),

            /// Space
            SizedBox(height: spacing),

            /// Variable Axes title with reset
            TestFontsResetVariablesView(),

            /// Divider
            Divider(),

            /// Manager Color text
            TestFontsManagerColorView(),

            /// Space
            SizedBox(
              height: isSmallScreen
                  ? AppDimensions.paddingOrMargin4
                  : AppDimensions.paddingOrMargin2,
            ),

            /// Italic text
            TestFontsItalicView(),

            /// Space
            SizedBox(
              height: isSmallScreen
                  ? spacing + AppDimensions.paddingOrMargin4
                  : AppDimensions.paddingOrMargin4,
            ),

            /// Font size
            TestFontsSizeView(constraints: constraints),

            /// Space
            SizedBox(
              height: isSmallScreen
                  ? spacing * AppDimensions.paddingOrMargin2
                  : spacing,
            ),

            /// Weight text
            TestFontsWeightView(constraints: constraints),
          ],
        ),
      ),
    );
  }
}
