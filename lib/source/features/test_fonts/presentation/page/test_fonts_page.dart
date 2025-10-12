import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_dimensions.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_container_text_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_floating_button_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_manager_view.dart';
import 'package:fonts_manager/source/layouts/app_text_layout.dart';

class TestFontsPage extends StatelessWidget {
  const TestFontsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => instance<TestFontsBloc>(),
      child: Scaffold(
        /// App Bar
        appBar: AppBar(
          centerTitle: true,
          forceMaterialTransparency: true,
          automaticallyImplyLeading: false,
          title: AppTextLayout(
            AppStrings.pageTestFont.tr(),
            fontWeight: FontWeight.bold,
          ),
        ),

        /// Body
        body: LayoutBuilder(
          builder: (context, constraints) {
            final isSmallScreen =
                constraints.maxWidth < AppConstants.deviceSize;

            return isSmallScreen
                ? SingleChildScrollView(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        /// Manager in text
                        TestFontsManagerView(constraints: constraints),

                        /// Container show text
                        TestFontsContainerTextView(constraints: constraints),
                      ],
                    ),
                  )
                : Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      /// Manager in text
                      Expanded(
                        child: SingleChildScrollView(
                          child: TestFontsManagerView(constraints: constraints),
                        ),
                      ),

                      /// Container show text
                      Expanded(
                        flex: AppDimensions.flexExpand02,
                        child: TestFontsContainerTextView(
                          constraints: constraints,
                        ),
                      ),
                    ],
                  );
          },
        ),

        /// Floating button to add text
        floatingActionButton:
            (Theme.of(context).platform == TargetPlatform.android ||
                Theme.of(context).platform == TargetPlatform.iOS)
            ? TestFontsFloatingButtonView()
            : null,
      ),
    );
  }
}
