part of 'specimen_bloc.dart';

class SpecimenState {
  final int tabIndex;
  final int glyphSetIndex;

  const SpecimenState({required this.tabIndex, required this.glyphSetIndex});

  const SpecimenState.defaultObj() : this(tabIndex: 0, glyphSetIndex: 0);

  SpecimenState copyWith({int? tabIndex, int? glyphSetIndex}) {
    return SpecimenState(
      tabIndex: tabIndex ?? this.tabIndex,
      glyphSetIndex: glyphSetIndex ?? this.glyphSetIndex,
    );
  }
}
