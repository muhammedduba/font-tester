import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fonts_manager/app.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/routes/app_pages.dart';
import 'package:fonts_manager/source/core/translations/app_language.dart';
import 'package:fonts_manager/source/features/glyph_detail/presentation/page/glyph_detail_page.dart';
import 'package:fonts_manager/source/features/specimen/presentation/page/specimen_page.dart';
import 'package:fonts_manager/source/features/splash/presentation/page/splash_page.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/test_fonts_page.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/views/test_fonts_stage_view.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/size_dial.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/widgets/weight_lens_rail.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> _pumpApp(
  WidgetTester tester,
  Locale locale, {
  Size logicalSize = const Size(390, 844),
}) async {
  tester.view.physicalSize = logicalSize * 3;
  tester.view.devicePixelRatio = 3;
  addTearDown(tester.view.reset);

  /// The router is static: give every test a fresh one, starting at splash
  AppRouter.reset();

  await tester.pumpWidget(
    EasyLocalization(
      supportedLocales: const [englishLocal, arabicLocal],
      fallbackLocale: englishLocal,
      startLocale: locale,
      path: assetPathLocalisation,
      child: const App(),
    ),
  );
  // Load translations, run the splash and enter the lab.
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

Future<void> _settle(WidgetTester tester, [int frames = 20]) async {
  for (var i = 0; i < frames; i++) {
    await tester.pump(const Duration(milliseconds: 100));
  }
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  /// Fresh singletons for every test (blocs must live in the test's own zone)
  setUp(() async {
    /// Asset futures cached by an earlier test belong to that test's zone
    rootBundle.clear();
    await instance.reset();
    await appDependencies();
  });

  final cases = <(Locale, Size)>[
    (englishLocal, const Size(390, 844)),
    (arabicLocal, const Size(390, 844)),
    (arabicLocal, const Size(360, 690)),
    (englishLocal, const Size(1366, 900)),
  ];

  for (final (locale, size) in cases) {
    testWidgets('full flow works in ${locale.languageCode} at $size', (
      tester,
    ) async {
      await _pumpApp(tester, locale, logicalSize: size);

      /// Splash handed over to the stage
      expect(find.byType(SplashPage), findsNothing);
      expect(find.byType(TestFontsPage), findsOneWidget);
      expect(find.byType(TestFontsStageView), findsOneWidget);

      /// Built-in library is there before any upload
      expect(find.text('Alexandria'), findsWidgets);
      await tester.tap(find.text('Alexandria').last);
      await _settle(tester);

      /// Weight tab shows the lens
      await tester.tap(find.byIcon(Icons.line_weight_rounded));
      await _settle(tester);
      expect(find.byType(WeightLensRail), findsOneWidget);

      /// Size tab shows the dial
      await tester.tap(find.byIcon(Icons.format_size_rounded));
      await _settle(tester);
      expect(find.byType(SizeDial), findsOneWidget);

      /// Style tab
      await tester.tap(find.byIcon(Icons.palette_outlined));
      await _settle(tester);

      /// Composer opens and sends a preset
      await tester.tap(find.byIcon(Icons.edit_outlined));
      await _settle(tester);
      expect(find.byType(TextField), findsOneWidget);
      await tester.tap(find.byIcon(Icons.close_rounded).first);
      await _settle(tester);

      /// Specimen
      AppRouter.router.push('/testFonts/specimen');
      await _settle(tester);
      expect(find.byType(SpecimenPage), findsOneWidget);
      await tester.tap(find.byIcon(Icons.waves_rounded));
      await _settle(tester);
      expect(find.byType(ListWheelScrollView), findsOneWidget);

      /// Glyph grid, then a glyph
      await tester.tap(find.byIcon(Icons.grid_view_rounded));
      await _settle(tester);
      expect(find.byType(GridView), findsOneWidget);

      AppRouter.router.push('/testFonts/specimen/glyph/0/1');
      await _settle(tester, 30);
      expect(find.byType(GlyphDetailPage), findsOneWidget);

      /// Weights tab of the specimen after coming back
      AppRouter.router.pop();
      await _settle(tester);
      await tester.tap(find.byIcon(Icons.stacked_line_chart_rounded));
      await _settle(tester);

      AppRouter.router.pop();
      await _settle(tester, 30);
      expect(find.byType(TestFontsPage), findsOneWidget);
    });
  }
}
