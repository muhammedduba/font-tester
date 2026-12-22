import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_dock_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_header_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_stage_view.dart';
import 'package:fonts_manager/source/layouts/app_ambient_background_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';

class TestFontsPage extends StatelessWidget {
  const TestFontsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: instance<TestFontsBloc>(),
      child: Scaffold(
        backgroundColor: Colors.transparent,
        body: AppAmbientBackgroundLayout(
          child: SafeArea(
            child: LayoutBuilder(
              builder: (context, constraints) {
                final isSmallScreen =
                    constraints.maxWidth < AppConstants.deviceSize;

                return isSmallScreen
                    ? Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          /// Header
                          const AppStaggerLayout(
                            index: 0,
                            child: TestFontsHeaderView(),
                          ),

                          /// Stage
                          const Expanded(
                            child: Padding(
                              padding: EdgeInsets.fromLTRB(12, 4, 12, 10),
                              child: AppStaggerLayout(
                                index: 1,
                                child: TestFontsStageView(),
                              ),
                            ),
                          ),

                          /// Dock
                          const Padding(
                            padding: EdgeInsets.fromLTRB(10, 0, 10, 10),
                            child: AppStaggerLayout(
                              index: 3,
                              rise: 60,
                              child: TestFontsDockView(),
                            ),
                          ),
                        ],
                      )
                    : Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          const AppStaggerLayout(
                            index: 0,
                            child: TestFontsHeaderView(),
                          ),
                          Expanded(
                            child: Padding(
                              padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  /// Dock as a side panel
                                  const SizedBox(
                                    width: 440,
                                    child: SingleChildScrollView(
                                      child: AppStaggerLayout(
                                        index: 2,
                                        child: TestFontsDockView(isWide: true),
                                      ),
                                    ),
                                  ),
                                  const SizedBox(width: 20),

                                  /// Stage
                                  const Expanded(
                                    child: AppStaggerLayout(
                                      index: 1,
                                      child: TestFontsStageView(),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
              },
            ),
          ),
        ),
      ),
    );
  }
}
