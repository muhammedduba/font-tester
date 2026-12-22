import 'dart:ui';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/specimen/presentation/bloc/specimen_bloc.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/views/specimen_glyph_grid_view.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/views/specimen_header_view.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/views/specimen_waterfall_view.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/views/specimen_weights_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_ambient_background_layout.dart';
import 'package:fonts_manager/source/layouts/app_liquid_segment_layout.dart';
import 'package:fonts_manager/source/layouts/app_swipe_dismiss_layout.dart';
import 'package:fonts_manager/source/layouts/app_top_bar_layout.dart';
import 'package:go_router/go_router.dart';

/// Type specimen of the font on stage: a 3D waterfall of sizes, every glyph,
/// and every weight, each one a tap away from the stage.
class SpecimenPage extends StatelessWidget {
  const SpecimenPage({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider.value(value: instance<TestFontsBloc>()),
        BlocProvider.value(value: instance<SpecimenBloc>()),
      ],
      child: AppSwipeDismissLayout(
        onDismiss: () => context.pop(),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: AppAmbientBackgroundLayout(
            child: SafeArea(
              child: BlocBuilder<SpecimenBloc, SpecimenState>(
                buildWhen: (p, c) => p.tabIndex != c.tabIndex,
                builder: (context, state) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTopBarLayout(
                        title: AppStrings.specimen.tr(),
                        onBack: () => context.pop(),
                      ),
                      const SpecimenHeaderView(),
                      Padding(
                        padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
                        child: AppLiquidSegmentLayout(
                          selectedIndex: state.tabIndex,
                          onChanged: (i) => context.read<SpecimenBloc>().add(
                            ChangeSpecimenTabEvent(tabIndex: i),
                          ),
                          items: [
                            AppLiquidSegmentItem(
                              icon: Icons.waves_rounded,
                              label: AppStrings.waterfall.tr(),
                            ),
                            AppLiquidSegmentItem(
                              icon: Icons.grid_view_rounded,
                              label: AppStrings.glyphs.tr(),
                            ),
                            AppLiquidSegmentItem(
                              icon: Icons.stacked_line_chart_rounded,
                              label: AppStrings.weights.tr(),
                            ),
                          ],
                        ),
                      ),
                      Expanded(
                        child: AnimatedSwitcher(
                          duration: AppMotion.slow,
                          switchInCurve: AppMotion.emphasized,
                          switchOutCurve: AppMotion.exit,
                          transitionBuilder: (child, animation) {
                            return AnimatedBuilder(
                              animation: animation,
                              child: child,
                              builder: (context, child) {
                                final t = animation.value;
                                return Opacity(
                                  opacity: t,
                                  child: Transform.scale(
                                    scale: 0.94 + 0.06 * t,
                                    child: ImageFiltered(
                                      imageFilter: ImageFilter.blur(
                                        sigmaX: 10 * (1 - t),
                                        sigmaY: 10 * (1 - t),
                                      ),
                                      child: child,
                                    ),
                                  ),
                                );
                              },
                            );
                          },
                          child: KeyedSubtree(
                            key: ValueKey(state.tabIndex),
                            child: switch (state.tabIndex) {
                              0 => const SpecimenWaterfallView(),
                              1 => const SpecimenGlyphGridView(),
                              _ => const SpecimenWeightsView(),
                            },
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
      ),
    );
  }
}
