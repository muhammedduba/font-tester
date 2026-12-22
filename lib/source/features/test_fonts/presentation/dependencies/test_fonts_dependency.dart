import 'package:fonts_manager/source/core/dependencies/app_binding.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';

class TestFontsDependency extends BaseBinding {
  @override
  void dependencies() {
    if (!instance.isRegistered<TestFontsBloc>()) {
      /// One lab for the whole app: the stage, the specimen and the glyph
      /// pages all look at the same font.
      instance.registerLazySingleton<TestFontsBloc>(() => TestFontsBloc());
    }
  }

  @override
  void dispose() {}
}
