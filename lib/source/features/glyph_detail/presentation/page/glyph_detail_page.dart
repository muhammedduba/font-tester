import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/features/glyph_detail/presentation/page/views/glyph_forms_view.dart';
import 'package:fonts_manager/source/features/glyph_detail/presentation/page/views/glyph_metrics_view.dart';
import 'package:fonts_manager/source/features/glyph_detail/presentation/page/views/glyph_weights_strip_view.dart';
import 'package:fonts_manager/source/features/specimen/presentation/utils/glyph_sets_utils.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/layouts/app_ambient_background_layout.dart';
import 'package:fonts_manager/source/layouts/app_stagger_layout.dart';
import 'package:fonts_manager/source/layouts/app_swipe_dismiss_layout.dart';
import 'package:fonts_manager/source/layouts/app_top_bar_layout.dart';
import 'package:go_router/go_router.dart';

/// Glyph inspector: one glyph at a time, huge, with its metric lines drawn
/// in, its contextual forms and all its weights. Swipe sideways for the next
/// glyph (the glyph drifts slower than the page, so it feels deep), swipe
/// from the edge to go back.
class GlyphDetailPage extends StatefulWidget {
  final int setIndex;
  final int glyphIndex;

  const GlyphDetailPage({
    super.key,
    required this.setIndex,
    required this.glyphIndex,
  });

  @override
  State<GlyphDetailPage> createState() => _GlyphDetailPageState();
}

class _GlyphDetailPageState extends State<GlyphDetailPage> {
  late final GlyphSet _set = GlyphSets.at(widget.setIndex);
  late final PageController _pages = PageController(
    initialPage: widget.glyphIndex.clamp(0, _set.glyphs.length - 1),
    viewportFraction: 1,
  );
  late int _current = widget.glyphIndex.clamp(0, _set.glyphs.length - 1);
  FontWeight? _weight;

  @override
  void dispose() {
    _pages.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider.value(
      value: instance<TestFontsBloc>(),
      child: AppSwipeDismissLayout(
        onDismiss: () => context.pop(),
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: AppAmbientBackgroundLayout(
            child: SafeArea(
              child: BlocBuilder<TestFontsBloc, TestFontsState>(
                builder: (context, state) {
                  final weight = _weight ?? state.fontWeight;

                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      AppTopBarLayout(
                        title: codePointLabel(_set.glyphs[_current]),
                        onBack: () => context.pop(),
                        trailing: Center(
                          child: Text(
                            '${_current + 1}/${_set.glyphs.length}',
                            style: const TextStyle(
                              fontFamily: AppFonts.iBMPlexSansArabic,
                              fontSize: 12,
                              color: AppColorsTheme.inkMuted,
                              fontFeatures: [FontFeature.tabularFigures()],
                            ),
                          ),
                        ),
                      ),
                      Expanded(
                        child: PageView.builder(
                          controller: _pages,
                          itemCount: _set.glyphs.length,
                          onPageChanged: (i) {
                            HapticFeedback.selectionClick();
                            setState(() => _current = i);
                          },
                          itemBuilder: (context, index) {
                            return AnimatedBuilder(
                              animation: _pages,
                              builder: (context, child) {
                                final page =
                                    _pages.hasClients &&
                                        _pages.position.haveDimensions
                                    ? _pages.page ?? _current.toDouble()
                                    : _current.toDouble();
                                final delta = (page - index).clamp(-1.0, 1.0);
                                return Opacity(
                                  opacity: 1 - delta.abs() * 0.5,
                                  child: child,
                                );
                              },
                              child: _GlyphPageBody(
                                glyph: _set.glyphs[index],
                                heroTag: 'glyph-${widget.setIndex}-$index',
                                isArabic: _set.isArabic,
                                state: state,
                                weight: weight,
                                pages: _pages,
                                index: index,
                                onWeight: (w) => setState(() => _weight = w),
                              ),
                            );
                          },
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 10),
                        child: Text(
                          AppStrings.swipeBackHint.tr(),
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontFamily: AppFonts.iBMPlexSansArabic,
                            fontSize: 11.5,
                            color: AppColorsTheme.inkMuted,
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

class _GlyphPageBody extends StatelessWidget {
  final String glyph;
  final String heroTag;
  final bool isArabic;
  final TestFontsState state;
  final FontWeight weight;
  final PageController pages;
  final int index;
  final ValueChanged<FontWeight> onWeight;

  const _GlyphPageBody({
    required this.glyph,
    required this.heroTag,
    required this.isArabic,
    required this.state,
    required this.weight,
    required this.pages,
    required this.index,
    required this.onWeight,
  });

  @override
  Widget build(BuildContext context) {
    final style = TextStyle(
      fontFamily: state.familyForWeight(weight),
      fontWeight: weight,
      fontStyle: state.isItalic ? FontStyle.italic : FontStyle.normal,
      color: AppColorsTheme.ink,
    );

    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
      children: [
        /// Parallax glyph card
        AnimatedBuilder(
          animation: pages,
          builder: (context, child) {
            final page = pages.hasClients && pages.position.haveDimensions
                ? pages.page ?? index.toDouble()
                : index.toDouble();
            final delta = (page - index).clamp(-1.0, 1.0);
            return Transform.translate(
              offset: Offset(delta * 90, 0),
              child: Transform.rotate(angle: delta * 0.08, child: child),
            );
          },
          child: Hero(
            tag: heroTag,
            flightShuttleBuilder: (_, animation, _, _, _) {
              return Material(
                color: AppColorsTheme.paperCard,
                borderRadius: BorderRadius.circular(28),
                child: FittedBox(
                  fit: BoxFit.scaleDown,
                  child: Padding(
                    padding: const EdgeInsets.all(8),
                    child: Text(glyph, style: style.copyWith(fontSize: 120)),
                  ),
                ),
              );
            },
            child: GlyphMetricsView(glyph: glyph, style: style),
          ),
        ),
        const SizedBox(height: 14),
        AppStaggerLayout(
          index: 2,
          child: GlyphWeightsStripView(
            glyph: glyph,
            weights: state.availableWeights,
            selected: weight,
            familyFor: state.familyForWeight,
            italic: state.isItalic,
            onSelected: onWeight,
          ),
        ),
        const SizedBox(height: 14),
        AppStaggerLayout(
          index: 4,
          child: GlyphFormsView(glyph: glyph, isArabic: isArabic, style: style),
        ),
      ],
    );
  }
}
