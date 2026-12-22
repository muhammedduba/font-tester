import 'dart:typed_data';

import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/bloc/test_fonts_bloc.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/built_in_fonts_utils.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<TestFontsState> _next(TestFontsBloc bloc, TestFontsEvent event) async {
  final future = bloc.stream.first;
  bloc.add(event);
  return future;
}

void main() {
  setUpAll(() async {
    TestWidgetsFlutterBinding.ensureInitialized();
    SharedPreferences.setMockInitialValues({});
    EasyLocalization.logger.enableBuildModes = [];
    await EasyLocalization.ensureInitialized();
  });

  test('starts with a built-in font on stage, never empty', () {
    final bloc = TestFontsBloc();
    expect(bloc.state.fontFamily, BuiltInFonts.plex.family);
    expect(bloc.state.previewText, isNotEmpty);
    expect(bloc.state.availableWeights.length, 7);
    bloc.close();
  });

  test('selecting a built-in font snaps the weight to one it has', () async {
    final bloc = TestFontsBloc();
    await _next(bloc, const ChangeFontWeightSliderEvent(weightValue: 100));
    final state = await _next(
      bloc,
      const SelectBuiltInFontEvent(font: BuiltInFonts.amiri),
    );
    expect(state.fontFamily, BuiltInFonts.amiri.family);
    expect(state.fontWeight, FontWeight.w400);
    bloc.close();
  });

  test('weight slider snaps to the nearest available weight', () async {
    final bloc = TestFontsBloc();
    await _next(bloc, const SelectBuiltInFontEvent(font: BuiltInFonts.almarai));
    final state = await _next(
      bloc,
      const ChangeFontWeightSliderEvent(weightValue: 560),
    );
    expect(fontWeightToSliderValue(state.fontWeight), anyOf(400, 700));
    expect(BuiltInFonts.almarai.weights, contains(state.fontWeight));
    bloc.close();
  });

  test('font size is clamped', () async {
    final bloc = TestFontsBloc();
    var state = await _next(bloc, const ChangeFontSizeEvent(fontSize: 9999));
    expect(state.fontSize, AppConstants.maximumFontSize);
    state = await _next(bloc, const ChangeFontSizeEvent(fontSize: -5));
    expect(state.fontSize, AppConstants.minimumFontSize);
    bloc.close();
  });

  test('empty preview text is ignored', () async {
    final bloc = TestFontsBloc();
    final before = bloc.state.previewText;
    bloc.add(const ChangePreviewTextEvent(newText: '   '));
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect(bloc.state.previewText, before);
    bloc.close();
  });

  test('snack bar message and upload target can be cleared', () async {
    final bloc = TestFontsBloc();
    var state = await _next(
      bloc,
      const SetUploadTargetWeightEvent(uploadTargetWeight: FontWeight.w700),
    );
    expect(state.uploadTargetWeight, FontWeight.w700);
    state = await _next(
      bloc,
      const SetUploadTargetWeightEvent(uploadTargetWeight: null),
    );
    expect(state.uploadTargetWeight, isNull);
    bloc.close();
  });

  test('uploaded file names lose their weight words', () {
    final font = UploadedFont(
      fileName: 'Cairo-SemiBold.ttf',
      familyName: 'x',
      weight: FontWeight.w600,
      bytes: Uint8List(0),
    );
    expect(font.displayName, 'Cairo');
  });
}
