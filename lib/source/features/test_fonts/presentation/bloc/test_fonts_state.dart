part of 'test_fonts_bloc.dart';

class TestFontsState {
  final StateAppEnum stateApp;
  final String? fontFamily;
  final Color textColor;
  final bool showTextColorPicker;
  final Color backgroundColor;
  final bool showBackgroundColorPicker;
  final bool isItalic;
  final double fontSize;
  final FontWeight fontWeight;
  final double sliderWeightValue;
  final String previewText;
  final TextEditingController? textController;
  final List<UploadedFont> uploadedFonts;
  final FontWeight? uploadTargetWeight;
  final String? snackBarMessage;

  const TestFontsState({
    required this.stateApp,
    this.fontFamily,
    required this.textColor,
    required this.showTextColorPicker,
    required this.backgroundColor,
    required this.showBackgroundColorPicker,
    required this.isItalic,
    required this.fontSize,
    required this.fontWeight,
    required this.sliderWeightValue,
    required this.previewText,
    required this.textController,
    required this.uploadedFonts,
    required this.uploadTargetWeight,
    required this.snackBarMessage,
  });

  TestFontsState.defaultObj()
    : this(
        stateApp: StateAppEnum.initial,
        fontFamily: null,
        textColor: Colors.black,
        showTextColorPicker: false,
        backgroundColor: Colors.transparent,
        showBackgroundColorPicker: false,
        isItalic: false,
        fontSize: 24.0,
        fontWeight: FontWeight.w400,
        sliderWeightValue: 400.0,
        previewText: AppConstants.fakeText,
        textController: TextEditingController(),
        uploadedFonts: const [],
        uploadTargetWeight: null,
        snackBarMessage: null,
      );

  TestFontsState copyWith({
    StateAppEnum? stateApp,
    String? fontFamily,
    Color? textColor,
    bool? showTextColorPicker,
    Color? backgroundColor,
    bool? showBackgroundColorPicker,
    bool? isItalic,
    double? fontSize,
    FontWeight? fontWeight,
    double? sliderWeightValue,
    String? previewText,
    TextEditingController? textController,
    List<UploadedFont>? uploadedFonts,
    FontWeight? uploadTargetWeight,
    String? snackBarMessage,
  }) {
    return TestFontsState(
      stateApp: stateApp ?? this.stateApp,
      fontFamily: fontFamily ?? this.fontFamily,
      textColor: textColor ?? this.textColor,
      showTextColorPicker: showTextColorPicker ?? this.showTextColorPicker,
      backgroundColor: backgroundColor ?? this.backgroundColor,
      showBackgroundColorPicker:
          showBackgroundColorPicker ?? this.showBackgroundColorPicker,
      isItalic: isItalic ?? this.isItalic,
      fontSize: fontSize ?? this.fontSize,
      fontWeight: fontWeight ?? this.fontWeight,
      sliderWeightValue: sliderWeightValue ?? this.sliderWeightValue,
      previewText: previewText ?? this.previewText,
      textController: textController ?? this.textController,
      uploadedFonts: uploadedFonts ?? this.uploadedFonts,
      uploadTargetWeight: uploadTargetWeight ?? this.uploadTargetWeight,
      snackBarMessage: snackBarMessage ?? this.snackBarMessage,
    );
  }
}
