part of 'specimen_bloc.dart';

abstract class SpecimenEvent extends Equatable {
  const SpecimenEvent();

  @override
  List<Object?> get props => [];
}

class ChangeSpecimenTabEvent extends SpecimenEvent {
  final int tabIndex;

  const ChangeSpecimenTabEvent({required this.tabIndex});

  @override
  List<Object?> get props => [tabIndex];
}

class ChangeGlyphSetEvent extends SpecimenEvent {
  final int glyphSetIndex;

  const ChangeGlyphSetEvent({required this.glyphSetIndex});

  @override
  List<Object?> get props => [glyphSetIndex];
}
