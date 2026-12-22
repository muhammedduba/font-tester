part of 'test_fonts_bloc.dart';

/// Where the font on stage comes from.
enum FontSourceEnum { builtIn, uploaded }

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

  /// Built-in library
  final FontSourceEnum fontSource;
  final BuiltInFont selectedBuiltInFont;

  /// Increases each time a new font file lands, the stage answers with a burst
  final int uploadBurstToken;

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
    required this.fontSource,
    required this.selectedBuiltInFont,
    required this.uploadBurstToken,
  });

  TestFontsState.defaultObj()
    : this(
        stateApp: StateAppEnum.initial,
        fontFamily: BuiltInFonts.plex.family,
        textColor: AppColorsTheme.ink,
        showTextColorPicker: false,
        backgroundColor: Colors.transparent,
        showBackgroundColorPicker: false,
        isItalic: false,
        fontSize: 32.0,
        fontWeight: FontWeight.w400,
        sliderWeightValue: 400.0,
        previewText: AppConstants.pangramArabic,
        textController: TextEditingController(),
        uploadedFonts: const [],
        uploadTargetWeight: null,
        snackBarMessage: null,
        fontSource: FontSourceEnum.builtIn,
        selectedBuiltInFont: BuiltInFonts.plex,
        uploadBurstToken: 0,
      );

  /// Weights the current font really has
  List<FontWeight> get availableWeights {
    if (isUploadedActive) {
      final weights = uploadedFonts.map((f) => f.weight).toSet().toList()
        ..sort((a, b) => a.value.compareTo(b.value));
      return weights;
    }
    return selectedBuiltInFont.weights;
  }

  bool get isUploadedActive =>
      fontSource == FontSourceEnum.uploaded && uploadedFonts.isNotEmpty;

  /// Name to show for the font on stage
  String get displayFamilyName {
    if (isUploadedActive) {
      final active = uploadedFonts.firstWhere(
        (f) => f.familyName == fontFamily,
        orElse: () => uploadedFonts.last,
      );
      return active.displayName;
    }
    return selectedBuiltInFont.displayName;
  }

  /// Family to use for weight [weight] (uploaded fonts keep one family per file)
  String? familyForWeight(FontWeight weight) {
    if (!isUploadedActive) return fontFamily;
    final match = uploadedFonts.where(
      (f) =>
          fontWeightToSliderValue(f.weight) == fontWeightToSliderValue(weight),
    );
    return match.isEmpty ? fontFamily : match.first.familyName;
  }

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
    bool clearUploadTargetWeight = false,
    String? snackBarMessage,
    bool clearSnackBarMessage = false,
    FontSourceEnum? fontSource,
    BuiltInFont? selectedBuiltInFont,
    int? uploadBurstToken,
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
      uploadTargetWeight: clearUploadTargetWeight
          ? null
          : uploadTargetWeight ?? this.uploadTargetWeight,
      snackBarMessage: clearSnackBarMessage
          ? null
          : snackBarMessage ?? this.snackBarMessage,
      fontSource: fontSource ?? this.fontSource,
      selectedBuiltInFont: selectedBuiltInFont ?? this.selectedBuiltInFont,
      uploadBurstToken: uploadBurstToken ?? this.uploadBurstToken,
    );
  }
}
