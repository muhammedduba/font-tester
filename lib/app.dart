import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/routes/app_pages.dart';
import 'package:fonts_manager/source/core/themes/app_colors_theme.dart';
import 'package:fonts_manager/source/core/utils/app_scroll_behavior_utils.dart';
import 'package:fonts_manager/source/core/utils/app_size_config_utils.dart';
import 'package:fonts_manager/source/core/utils/app_tap_origin_utils.dart';
import 'package:fonts_manager/source/core/values/constant/app_fonts.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:responsive_sizer/responsive_sizer.dart';

class App extends StatelessWidget {
  const App({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveSizer(
      maxMobileWidth: 360,
      builder: (context, orientation, screenType) {
        return MaterialApp.router(
          /// Router
          routerConfig: AppRouter.router,

          /// Name App
          title: AppStrings.appName.tr(),

          /// Cancel check marker in corner
          debugShowCheckedModeBanner: false,

          /// Theme (warm paper, ink and clay)
          theme: ThemeData(
            useMaterial3: true,
            fontFamily: AppFonts.iBMPlexSansArabic,
            scaffoldBackgroundColor: AppColorsTheme.paper,
            splashFactory: NoSplash.splashFactory,
            highlightColor: Colors.transparent,
            colorScheme: ColorScheme.fromSeed(
              seedColor: AppColorsTheme.clay,
              surface: AppColorsTheme.paper,
              primary: AppColorsTheme.clay,
            ),
            popupMenuTheme: const PopupMenuThemeData(
              color: AppColorsTheme.paperCard,
              textStyle: TextStyle(
                fontFamily: AppFonts.iBMPlexSansArabic,
                color: AppColorsTheme.ink,
              ),
            ),
          ),

          /// iOS-like scrolling on every platform
          scrollBehavior: const AppScrollBehaviorUtils(),

          /// Localization
          locale: context.locale,
          supportedLocales: context.supportedLocales,
          localizationsDelegates: context.localizationDelegates,

          /// Responsive
          builder: (BuildContext context, Widget? child) {
            /// Init Size config
            AppSizeConfigUtils().init(context);

            final MediaQueryData data = MediaQuery.of(context);
            return MediaQuery(
              data: data.copyWith(textScaler: const TextScaler.linear(1)),

              /// Remember touches so pages open from the finger
              child: AppTapOriginUtils.tracker(child: child!),
            );
          },
        );
      },
    );
  }
}
