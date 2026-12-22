import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/routes/app_routes.dart';
import 'package:fonts_manager/source/features/splash/presentation/page/views/splash_type_reveal_view.dart';
import 'package:fonts_manager/source/layouts/app_ambient_background_layout.dart';
import 'package:go_router/go_router.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    void openLab() => context.go(AppRoutes.testFonts);

    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AppAmbientBackgroundLayout(
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,

          /// Tap anywhere to skip
          onTap: openLab,
          child: Center(child: SplashTypeRevealView(onFinished: openLab)),
        ),
      ),
    );
  }
}
