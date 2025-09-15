import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/enums/state_app_enum.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';

part 'test_fonts_event.dart';
part 'test_fonts_state.dart';

class TestFontsBloc extends Bloc<TestFontsEvent, TestFontsState> {
  TestFontsBloc() : super(TestFontsState.defaultObj()) {
    on<GetFontEvent>(_getFontEvent);
    on<ResetFontEvent>(_resetFontEvent);
    on<ResetVariableAxesEvent>(_resetVariableAxesEvent);
    on<OpenTextColorPickerEvent>(_openTextColorPickerEvent);
    on<ChangeTextColorEvent>(_changeTextColorEvent);
    on<OpenBackgroundColorPickerEvent>(_openBackgroundColorPickerEvent);
    on<ChangeBackgroundColorEvent>(_changeBackgroundColorEvent);
    on<CloseColorPickerEvent>(_closeColorPickerEvent);
    on<ToggleItalicEvent>(_toggleItalicEvent);
    on<IncreaseFontSizeEvent>(_increaseFontSizeEvent);
    on<DecreaseFontSizeEvent>(_decreaseFontSizeEvent);
    on<ChangeFontSizeEvent>(_changeFontSizeEvent);
    on<ChangeFontWeightDropdownEvent>(_changeFontWeightDropdownEvent);
    on<ChangeFontWeightSliderEvent>(_changeFontWeightSliderEvent);
    on<ChangePreviewTextEvent>(_onChangePreviewText);
  }

  /// select font from device and load it to app
  // Future<void> _getFontEvent(event, emit) async {
  //   emit(state.copyWith(stateApp: StateAppEnum.loading));
  //
  //   try {
  //     FilePickerResult? result = await FilePicker.platform.pickFiles(
  //       type: FileType.custom,
  //       allowedExtensions: ['ttf', 'otf'],
  //     );
  //
  //     if (result != null && result.files.single.path != null) {
  //       String filePath = result.files.single.path!;
  //       String familyName =
  //           "customFont_${DateTime.now().millisecondsSinceEpoch}";
  //
  //       ByteData fontData = ByteData.sublistView(
  //         await File(filePath).readAsBytes(),
  //       );
  //
  //       FontLoader loader = FontLoader(familyName);
  //       loader.addFont(Future.value(fontData));
  //       await loader.load();
  //
  //       emit(
  //         state.copyWith(stateApp: StateAppEnum.loaded, fontFamily: familyName),
  //       );
  //     } else {
  //       emit(state.copyWith(stateApp: StateAppEnum.failure));
  //     }
  //   } catch (e) {
  //     emit(state.copyWith(stateApp: StateAppEnum.failure));
  //   }
  // }

  Future<void> _getFontEvent(event, emit) async {
    emit(state.copyWith(stateApp: StateAppEnum.loading));

    try {
      FilePickerResult? result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['ttf', 'otf'],
        withData: true,
      );

      if (result == null) {
        emit(state.copyWith(stateApp: StateAppEnum.failure));
        return;
      }

      final picked = result.files.single;

      Uint8List? fileBytes = picked.bytes;

      if (fileBytes == null) {
        emit(state.copyWith(stateApp: StateAppEnum.failure));
        return;
      }

      final ByteData fontData = ByteData.sublistView(fileBytes);

      final String familyName =
          'customFont_${DateTime.now().millisecondsSinceEpoch}';

      final FontLoader loader = FontLoader(familyName);
      loader.addFont(Future.value(fontData));
      await loader.load();

      emit(
        state.copyWith(stateApp: StateAppEnum.loaded, fontFamily: familyName),
      );
    } catch (e) {
      emit(state.copyWith(stateApp: StateAppEnum.failure));
    }
  }

  /// Reset font to dynamic font family
  Future<void> _resetFontEvent(event, emit) async {
    emit(state.copyWith(fontFamily: AppConstants.emptyText));
  }

  /// Reset value of variable axes to default
  void _resetVariableAxesEvent(event, emit) {
    // emit(TestFontsState.defaultObj());
    emit(
      state.copyWith(
        textColor: Colors.black,
        backgroundColor: Colors.transparent,
        isItalic: false,
        fontSize: 24,
        fontWeight: FontWeight.w400,
        sliderWeightValue: 400,
      ),
    );
  }

  /// Open picker color for change text color
  void _openTextColorPickerEvent(event, emit) {
    emit(state.copyWith(showTextColorPicker: true));
  }

  /// Change text color value
  void _changeTextColorEvent(event, emit) {
    emit(state.copyWith(textColor: event.textColor));
  }

  /// Open picker color for change background color
  void _openBackgroundColorPickerEvent(event, emit) {
    emit(state.copyWith(showBackgroundColorPicker: true));
  }

  /// Change background color value
  void _changeBackgroundColorEvent(event, emit) {
    emit(state.copyWith(backgroundColor: event.backgroundColor));
  }

  /// Close picker color
  void _closeColorPickerEvent(event, emit) {
    emit(
      state.copyWith(
        showTextColorPicker: false,
        showBackgroundColorPicker: false,
      ),
    );
  }

  /// Make text is italic and default
  void _toggleItalicEvent(event, emit) {
    emit(state.copyWith(isItalic: event.isItalic));
  }

  /// Increase font size by 1
  void _increaseFontSizeEvent(event, emit) {
    final newSize = (state.fontSize + 1).clamp(
      AppConstants.minimumFontSize,
      AppConstants.maximumFontSize,
    );
    emit(state.copyWith(fontSize: newSize));
  }

  /// Decrease font size by 1
  void _decreaseFontSizeEvent(event, emit) {
    final newSize = (state.fontSize - 1).clamp(
      AppConstants.minimumFontSize,
      AppConstants.maximumFontSize,
    );
    emit(state.copyWith(fontSize: newSize));
  }

  /// Change font size
  void _changeFontSizeEvent(event, emit) {
    emit(state.copyWith(fontSize: event.fontSize));
  }

  /// Change font weight by dropDown
  void _changeFontWeightDropdownEvent(event, emit) {
    final sliderValue = fontWeightToSliderValue(event.fontWeight);
    emit(
      state.copyWith(
        fontWeight: event.fontWeight,
        sliderWeightValue: sliderValue,
      ),
    );
  }

  /// Change font weight by Slider
  void _changeFontWeightSliderEvent(event, emit) {
    final fontWeight = mapWeightValueToFontWeight(event.weightValue);
    emit(
      state.copyWith(
        fontWeight: fontWeight,
        sliderWeightValue: event.weightValue,
      ),
    );
  }

  /// Change Preview text in container
  Future<void> _onChangePreviewText(event, emit) async {
    emit(state.copyWith(previewText: event.newText));
  }
}
