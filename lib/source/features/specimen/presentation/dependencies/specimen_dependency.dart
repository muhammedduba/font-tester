import 'package:fonts_manager/source/core/dependencies/app_binding.dart';
import 'package:fonts_manager/source/core/dependencies/app_dependencies.dart';
import 'package:fonts_manager/source/features/specimen/presentation/bloc/specimen_bloc.dart';

class SpecimenDependency extends BaseBinding {
  @override
  void dependencies() {
    if (!instance.isRegistered<SpecimenBloc>()) {
      /// Kept for the whole session, so the chosen tab and glyph set are
      /// still there when the user comes back from a glyph.
      instance.registerLazySingleton<SpecimenBloc>(() => SpecimenBloc());
    }
  }

  @override
  void dispose() {}
}
