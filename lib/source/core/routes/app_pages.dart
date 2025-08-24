import 'package:fonts_manager/source/core/routes/app_routes.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/page/test_fonts_page.dart';
import 'package:go_router/go_router.dart';

abstract class AppRouter {
  static final GoRouter router = GoRouter(
    initialLocation: AppRoutes.testFonts,
    routes: [
      /// Test font page
      GoRoute(
        path: AppRoutes.testFonts,
        builder: (context, state) => const TestFontsPage(),
      ),
    ],
  );
}
