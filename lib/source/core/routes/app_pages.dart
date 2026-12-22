import 'package:flutter/foundation.dart';
import 'package:fonts_manager/source/core/routes/app_page_transitions.dart';
import 'package:fonts_manager/source/core/routes/app_routes.dart';
import 'package:fonts_manager/source/features/glyph_detail/presentation/page/glyph_detail_page.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/specimen_page.dart';
import 'package:fonts_manager/source/features/splash/presentation/page/splash_page.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/test_fonts_page.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static GoRouter router = _create();

  /// Builds a fresh router (used by widget tests, which mount the app more
  /// than once in the same run).
  @visibleForTesting
  static void reset() => router = _create();

  static GoRouter _create() => GoRouter(
    initialLocation: AppRoutes.splash,
    routes: [
      /// Splash page
      GoRoute(
        path: AppRoutes.splash,
        builder: (context, state) => const SplashPage(),
      ),

      /// Test font page
      GoRoute(
        path: AppRoutes.testFonts,
        pageBuilder: (context, state) =>
            dissolvePage(state: state, child: const TestFontsPage()),
        routes: [
          /// Specimen page
          GoRoute(
            path: AppRoutes.specimen,
            pageBuilder: (context, state) =>
                inkLensPage(state: state, child: const SpecimenPage()),
            routes: [
              /// Glyph detail page
              GoRoute(
                path: AppRoutes.glyph,
                pageBuilder: (context, state) {
                  final set =
                      int.tryParse(state.pathParameters['set'] ?? '') ?? 0;
                  final index =
                      int.tryParse(state.pathParameters['index'] ?? '') ?? 0;
                  return inkLensPage(
                    state: state,
                    child: GlyphDetailPage(setIndex: set, glyphIndex: index),
                  );
                },
              ),
            ],
          ),
        ],
      ),
    ],
  );
}
