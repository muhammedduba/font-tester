import 'package:bloc/bloc.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:equatable/equatable.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter/services.dart' as ui;
import 'package:fonts_manager/source/core/values/constant/app_constants.dart';
import 'package:fonts_manager/source/core/values/constant/app_strings.dart';
import 'package:fonts_manager/source/core/values/enums/state_app_enum.dart';
import 'package:fonts_manager/source/features/test_fonts/presentation/utils/fonts_weight_option_utils.dart';

part 'test_fonts_event.dart';
part 'test_fonts_state.dart';

class TestFontsBloc extends Bloc<TestFontsEvent, TestFontsState> {
  TestFontsBloc() : super(TestFontsState.defaultObj()) {
    on<ResetFontEvent>(_onResetFontEvent);
    on<SetUploadTargetWeightEvent>(_onSetUploadTargetWeightEvent);
    on<UploadFontEvent>(_onUploadFontEvent);
    on<RemoveUploadedFontEvent>(_onRemoveUploadedFontEvent);
    on<ClearSnackBarEvent>(_onClearSnackBarEvent);

    on<ResetVariableAxesEvent>(_onResetVariableAxesEvent);
    on<OpenTextColorPickerEvent>(_onOpenTextColorPickerEvent);
    on<ChangeTextColorEvent>(_onChangeTextColorEvent);
    on<OpenBackgroundColorPickerEvent>(_onOpenBackgroundColorPickerEvent);
    on<ChangeBackgroundColorEvent>(_onChangeBackgroundColorEvent);
    on<CloseColorPickerEvent>(_onCloseColorPickerEvent);
    on<ToggleItalicEvent>(_onToggleItalicEvent);
    on<IncreaseFontSizeEvent>(_onIncreaseFontSizeEvent);
    on<DecreaseFontSizeEvent>(_onDecreaseFontSizeEvent);
    on<ChangeFontSizeEvent>(_onChangeFontSizeEvent);
    on<ChangeFontWeightDropdownEvent>(_onChangeFontWeightDropdownEvent);
    on<ChangeFontWeightSliderEvent>(_onChangeFontWeightSliderEvent);
    on<ChangePreviewTextEvent>(_onChangePreviewTextEvent);
  }

  /// Reset font to dynamic font family
  Future<void> _onResetFontEvent(event, emit) async {
    emit(
      state.copyWith(
        fontFamily: AppConstants.emptyText,
        uploadedFonts: const [],
        uploadTargetWeight: null,
        snackBarMessage: null,
      ),
    );
  }

  /// Select target weight from drop down to upload font
  Future<void> _onSetUploadTargetWeightEvent(event, emit) async {
    emit(state.copyWith(uploadTargetWeight: event.uploadTargetWeight));
  }

  /// select font from device and load it to app
  Future<void> _onUploadFontEvent(event, emit) async {
    emit(state.copyWith(stateApp: StateAppEnum.loading));

    try {
      final result = await FilePicker.platform.pickFiles(
        type: FileType.custom,
        allowedExtensions: ['ttf', 'otf'],
        withData: true,
      );

      if (result == null) {
        emit(state.copyWith(stateApp: StateAppEnum.empty));
        return;
      }

      final picked = result.files.single;
      final bytes = picked.bytes;
      final filename = picked.name;

      if (bytes == null) {
        emit(
          state.copyWith(
            stateApp: StateAppEnum.failure,
            snackBarMessage: AppStrings.errorReadFile.tr(),
          ),
        );
        return;
      }

      final detected = inferWeightFromFileName(filename);
      final target = state.uploadTargetWeight;

      if (target != null) {
        final detectedWeight = detected;
        final matches =
            (detectedWeight != null &&
                fontWeightToSliderValue(detectedWeight) ==
                    fontWeightToSliderValue(target)) ||
            false;

        if (!matches) {
          emit(
            state.copyWith(
              stateApp: StateAppEnum.failure,
              snackBarMessage:
                  AppStrings.errorUploadCorrectWeight.tr() +
                  fontWeightLabel(target),
            ),
          );
          return;
        }
      }

      final finalWeight = detected ?? target ?? FontWeight.w400;

      final nameWithoutExt = filename
          .split('.')
          .first
          .replaceAll(RegExp(r'\s+'), '_');
      final familyName =
          'custom_${nameWithoutExt}_${DateTime.now().millisecondsSinceEpoch}';

      final loader = ui.FontLoader(familyName);
      final byteData = ByteData.sublistView(bytes);
      loader.addFont(Future.value(byteData));
      await loader.load();

      final updatedList = List<UploadedFont>.from(state.uploadedFonts);
      updatedList.removeWhere(
        (f) =>
            fontWeightToSliderValue(f.weight) ==
            fontWeightToSliderValue(finalWeight),
      );

      updatedList.add(
        UploadedFont(
          fileName: filename,
          familyName: familyName,
          weight: finalWeight,
          bytes: bytes,
        ),
      );

      emit(
        state.copyWith(
          stateApp: StateAppEnum.loaded,
          uploadedFonts: updatedList,
          fontFamily: familyName,
          fontWeight: finalWeight,
          sliderWeightValue: fontWeightToSliderValue(finalWeight),
          snackBarMessage: AppStrings.successUpload.tr(),
        ),
      );
    } catch (e, st) {
      debugPrint('Error in GetFontEvent: $e\n$st');
      emit(
        state.copyWith(
          stateApp: StateAppEnum.failure,
          snackBarMessage: AppStrings.errorUpload.tr(),
        ),
      );
    }
  }

  /// Delete font uploaded from list fonts
  void _onRemoveUploadedFontEvent(event, emit) {
    final updated = state.uploadedFonts
        .where((f) => f.familyName != event.familyName)
        .toList();

    if (updated.isEmpty) {
      emit(
        state.copyWith(
          fontFamily: AppConstants.emptyText,
          uploadedFonts: const [],
          uploadTargetWeight: null,
          snackBarMessage: AppStrings.successDelete.tr(),
        ),
      );
      return;
    }

    String? newFamily = state.fontFamily;
    FontWeight newWeight = state.fontWeight;
    double newSlider = state.sliderWeightValue;

    if (state.fontFamily == event.familyName) {
      final last = updated.last;
      newFamily = last.familyName;
      newWeight = last.weight;
      newSlider = fontWeightToSliderValue(last.weight);
    }

    emit(
      state.copyWith(
        uploadedFonts: updated,
        fontFamily: newFamily,
        fontWeight: newWeight,
        sliderWeightValue: newSlider,
        snackBarMessage: AppStrings.successDelete.tr(),
      ),
    );
  }

  /// Make message empty
  void _onClearSnackBarEvent(event, emit) {
    emit(state.copyWith(snackBarMessage: null));
  }

  /// Reset value of variable axes to default
  void _onResetVariableAxesEvent(event, emit) {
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
  void _onOpenTextColorPickerEvent(event, emit) {
    emit(state.copyWith(showTextColorPicker: true));
  }

  /// Change text color value
  void _onChangeTextColorEvent(event, emit) {
    emit(state.copyWith(textColor: event.textColor));
  }

  /// Open picker color for change background color
  void _onOpenBackgroundColorPickerEvent(event, emit) {
    emit(state.copyWith(showBackgroundColorPicker: true));
  }

  /// Change background color value
  void _onChangeBackgroundColorEvent(event, emit) {
    emit(state.copyWith(backgroundColor: event.backgroundColor));
  }

  /// Close picker color
  void _onCloseColorPickerEvent(event, emit) {
    emit(
      state.copyWith(
        showTextColorPicker: false,
        showBackgroundColorPicker: false,
      ),
    );
  }

  /// Make text is italic and default
  void _onToggleItalicEvent(event, emit) {
    emit(state.copyWith(isItalic: event.isItalic));
  }

  /// Increase font size by 1
  void _onIncreaseFontSizeEvent(event, emit) {
    final newSize = (state.fontSize + 1).clamp(
      AppConstants.minimumFontSize,
      AppConstants.maximumFontSize,
    );
    emit(state.copyWith(fontSize: newSize));
  }

  /// Decrease font size by 1
  void _onDecreaseFontSizeEvent(event, emit) {
    final newSize = (state.fontSize - 1).clamp(
      AppConstants.minimumFontSize,
      AppConstants.maximumFontSize,
    );
    emit(state.copyWith(fontSize: newSize));
  }

  /// Change font size
  void _onChangeFontSizeEvent(event, emit) {
    emit(state.copyWith(fontSize: event.fontSize));
  }

  /// Change font weight by dropDown
  void _onChangeFontWeightDropdownEvent(event, emit) {
    final match = state.uploadedFonts.firstWhere(
      (f) {
        return fontWeightToSliderValue(f.weight) ==
            fontWeightToSliderValue(event.fontWeight);
      },
      orElse: () => UploadedFont(
        fileName: '',
        familyName: state.fontFamily ?? '',
        weight: event.fontWeight,
        bytes: Uint8List(0),
      ),
    );

    if (match.fileName.isEmpty) {
      emit(
        state.copyWith(
          fontWeight: event.fontWeight,
          sliderWeightValue: fontWeightToSliderValue(event.fontWeight),
        ),
      );
    } else {
      emit(
        state.copyWith(
          fontWeight: match.weight,
          sliderWeightValue: fontWeightToSliderValue(match.weight),
          fontFamily: match.familyName,
        ),
      );
    }
  }

  /// Change font weight by Slider
  void _onChangeFontWeightSliderEvent(event, emit) {
    final rawValue = event.weightValue;
    if (state.uploadedFonts.isNotEmpty) {
      final availableValues = state.uploadedFonts
          .map((u) => fontWeightToSliderValue(u.weight))
          .toList();
      double nearest = availableValues.first;
      double bestDiff = (rawValue - nearest).abs();
      for (final v in availableValues) {
        final diff = (rawValue - v).abs();
        if (diff < bestDiff) {
          bestDiff = diff;
          nearest = v;
        }
      }

      final weight = mapWeightValueToFontWeight(nearest);
      final match = state.uploadedFonts.firstWhere(
        (f) => fontWeightToSliderValue(f.weight) == nearest,
        orElse: () => state.uploadedFonts.first,
      );

      emit(
        state.copyWith(
          fontWeight: weight,
          sliderWeightValue: nearest,
          fontFamily: match.familyName,
        ),
      );
    } else {
      final rounded = (rawValue / 100).round() * 100;
      final weight = mapWeightValueToFontWeight(rounded.toDouble());
      emit(
        state.copyWith(
          fontWeight: weight,
          sliderWeightValue: rounded.toDouble(),
        ),
      );
    }
  }

  /// Change Preview text in container
  Future<void> _onChangePreviewTextEvent(event, emit) async {
    emit(state.copyWith(previewText: event.newText));
  }
}
