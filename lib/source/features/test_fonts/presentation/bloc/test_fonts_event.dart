part of 'test_fonts_bloc.dart';

abstract class TestFontsEvent extends Equatable {
  const TestFontsEvent();

  @override
  List<Object?> get props => [];
}

/// No Params
class UploadFontEvent extends TestFontsEvent {}

class ResetFontEvent extends TestFontsEvent {}

class ResetVariableAxesEvent extends TestFontsEvent {}

class OpenTextColorPickerEvent extends TestFontsEvent {}

class OpenBackgroundColorPickerEvent extends TestFontsEvent {}

class CloseColorPickerEvent extends TestFontsEvent {}

class IncreaseFontSizeEvent extends TestFontsEvent {}

class DecreaseFontSizeEvent extends TestFontsEvent {}

class ClearSnackBarEvent extends TestFontsEvent {}

/// Params
class SetUploadTargetWeightEvent extends TestFontsEvent {
  /// Null means "detect the weight from the file name"
  final FontWeight? uploadTargetWeight;

  const SetUploadTargetWeightEvent({required this.uploadTargetWeight});
}

class SelectBuiltInFontEvent extends TestFontsEvent {
  final BuiltInFont font;

  const SelectBuiltInFontEvent({required this.font});
}

class SelectUploadedSourceEvent extends TestFontsEvent {}

class RemoveUploadedFontEvent extends TestFontsEvent {
  final String familyName;

  const RemoveUploadedFontEvent({required this.familyName});
}

class ChangeTextColorEvent extends TestFontsEvent {
  final Color textColor;

  const ChangeTextColorEvent({required this.textColor});
}

class ChangeBackgroundColorEvent extends TestFontsEvent {
  final Color backgroundColor;

  const ChangeBackgroundColorEvent({required this.backgroundColor});
}

class ToggleItalicEvent extends TestFontsEvent {
  final bool isItalic;

  const ToggleItalicEvent({required this.isItalic});
}

class ChangeFontSizeEvent extends TestFontsEvent {
  final double fontSize;

  const ChangeFontSizeEvent({required this.fontSize});
}

class ChangeFontWeightDropdownEvent extends TestFontsEvent {
  final FontWeight fontWeight;

  const ChangeFontWeightDropdownEvent({required this.fontWeight});
}

class ChangeFontWeightSliderEvent extends TestFontsEvent {
  final double weightValue;

  const ChangeFontWeightSliderEvent({required this.weightValue});
}

class ChangePreviewTextEvent extends TestFontsEvent {
  final String newText;

  const ChangePreviewTextEvent({required this.newText});
}
