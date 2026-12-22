import 'package:fonts_manager/source/features/specimen/presentation/dependencies/specimen_dependency.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/dependencies/test_fonts_dependency.dart';
import 'package:get_it/get_it.dart';

final instance = GetIt.instance;

Future<void> appDependencies() async {
  /// Font test feature injection
  TestFontsDependency().dependencies();

  /// Specimen feature injection
  SpecimenDependency().dependencies();
}
