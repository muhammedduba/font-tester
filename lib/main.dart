import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:fonts_manager/source/core/bloc/bloc_observer.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/core/translations/app_language.dart';

import 'app.dart';

Future<void> main() async {
  /// Inject widget app
  WidgetsFlutterBinding.ensureInitialized();

  /// Set screen on vertical mode
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  /// Init Bloc observer
  Bloc.observer = MyBlocObserver();

  /// Init Translation
  await Future.wait([EasyLocalization.ensureInitialized(), appDependencies()]);

  /// App
  runApp(
    EasyLocalization(
      supportedLocales: const [englishLocal, arabicLocal],
      fallbackLocale: englishLocal,
      path: assetPathLocalisation,
      child: const App(),
    ),
  );
}
