import 'dart:ui';

import 'package:easy_localization/easy_localization.dart' hide TextDirection;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/motion/app_motion.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_library_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_list_uploaded_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/fonts/test_fonts_upload_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_italic_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_manager_color_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_reset_variables_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_size_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/variables/test_fonts_weight_view.dart';
import 'package:fonts_manager/source/layouts/app_glass_layout.dart';
import 'package:fonts_manager/source/layouts/app_liquid_segment_layout.dart';

/// Floating glass dock holding every control, one tab at a time.
///
/// Tabs switch with a liquid pill; the panel glides sideways in the direction
/// of travel while the dock breathes to its new height. Pull the handle down
/// to tuck the panel away and give the stage the whole screen.
class TestFontsDockView extends StatefulWidget {
  final bool isWide;

  const TestFontsDockView({super.key, this.isWide = false});

  @override
  State<TestFontsDockView> createState() => _TestFontsDockViewState();
}

class _TestFontsDockViewState extends State<TestFontsDockView> {
  int _tab = 0;
  int _previousTab = 0;
  bool _expanded = true;

  void _select(int tab) {
    setState(() {
      _previousTab = _tab;
      _tab = tab;
      _expanded = true;
    });
  }

  void _setExpanded(bool value) {
    if (_expanded == value) return;
    HapticFeedback.lightImpact();
    setState(() => _expanded = value);
  }

  @override
  Widget build(BuildContext context) {
    final items = [
      AppLiquidSegmentItem(
        icon: Icons.font_download_outlined,
        label: AppStrings.tabFonts.tr(),
      ),
      AppLiquidSegmentItem(
        icon: Icons.line_weight_rounded,
        label: AppStrings.tabWeight.tr(),
      ),
      AppLiquidSegmentItem(
        icon: Icons.format_size_rounded,
        label: AppStrings.tabSize.tr(),
      ),
      AppLiquidSegmentItem(
        icon: Icons.palette_outlined,
        label: AppStrings.tabStyle.tr(),
      ),
    ];

    return AppGlassLayout(
      borderRadius: BorderRadius.circular(32),
      padding: const EdgeInsets.fromLTRB(12, 6, 12, 12),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          /// Grab handle
          if (!widget.isWide)
            GestureDetector(
              behavior: HitTestBehavior.opaque,
              onTap: () => _setExpanded(!_expanded),
              onVerticalDragUpdate: (d) {
                if (d.delta.dy > 4) _setExpanded(false);
                if (d.delta.dy < -4) _setExpanded(true);
              },
              child: SizedBox(
                height: 20,
                child: Center(
                  child: AnimatedContainer(
                    duration: AppMotion.medium,
                    curve: AppMotion.emphasized,
                    width: _expanded ? 36 : 56,
                    height: 5,
                    decoration: BoxDecoration(
                      color: AppColorsTheme.inkMuted.withValues(alpha: 0.5),
                      borderRadius: BorderRadius.circular(3),
                    ),
                  ),
                ),
              ),
            )
          else
            const SizedBox(height: 6),

          /// Panel
          AnimatedSize(
            duration: AppMotion.slow,
            curve: AppMotion.emphasized,
            alignment: Alignment.bottomCenter,
            child: _expanded
                ? Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: AnimatedSwitcher(
                      duration: AppMotion.slow,
                      switchInCurve: AppMotion.emphasized,
                      switchOutCurve: AppMotion.exit,
                      transitionBuilder: (child, animation) =>
                          _glide(context, child, animation),
                      layoutBuilder: (current, previous) => Stack(
                        alignment: Alignment.topCenter,
                        children: [
                          ...previous.map(
                            (p) =>
                                Positioned(left: 0, right: 0, top: 0, child: p),
                          ),
                          if (current != null) current,
                        ],
                      ),
                      child: KeyedSubtree(
                        key: ValueKey(_tab),
                        child: _panel(_tab),
                      ),
                    ),
                  )
                : const SizedBox(width: double.infinity),
          ),

          /// Tabs
          AppLiquidSegmentLayout(
            items: items,
            selectedIndex: _tab,
            onChanged: _select,
          ),
        ],
      ),
    );
  }

  /// Panels slide from the side the user is travelling to, with a light blur.
  Widget _glide(
    BuildContext context,
    Widget child,
    Animation<double> animation,
  ) {
    final isIncoming = child.key == ValueKey(_tab);
    final forward = _tab >= _previousTab;
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final sign =
        (forward ? 1.0 : -1.0) * (isIncoming ? 1 : -1) * (rtl ? -1 : 1);

    return AnimatedBuilder(
      animation: animation,
      child: child,
      builder: (context, child) {
        final t = animation.value;
        final sigma = 6 * (1 - t);
        return Opacity(
          opacity: t.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(sign * 40 * (1 - t), 0),
            child: ImageFiltered(
              imageFilter: ImageFilter.blur(sigmaX: sigma, sigmaY: sigma),
              child: child,
            ),
          ),
        );
      },
    );
  }

  Widget _panel(int tab) {
    switch (tab) {
      case 0:
        return const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TestFontsUploadView(),
            SizedBox(height: 12),
            TestFontsLibraryView(),
            TestFontsListUploadedView(),
          ],
        );
      case 1:
        return const TestFontsWeightView();
      case 2:
        return const TestFontsSizeView();
      default:
        return const Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            TestFontsItalicView(),
            SizedBox(height: 8),
            TestFontsManagerColorView(),
            SizedBox(height: 4),
            TestFontsResetVariablesView(),
          ],
        );
    }
  }
}
