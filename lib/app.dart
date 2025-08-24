import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:fonts_manager/source/core/routes/app_pages.dart';
import 'package:fonts_manager/source/core/utils/app_size_config_utils.dart';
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
              child: child!,
            );
          },
        );
      },
    );
  }
}
