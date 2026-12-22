import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';

part 'specimen_event.dart';
part 'specimen_state.dart';

class SpecimenBloc extends Bloc<SpecimenEvent, SpecimenState> {
  SpecimenBloc() : super(const SpecimenState.defaultObj()) {
    on<ChangeSpecimenTabEvent>(_onChangeSpecimenTabEvent);
    on<ChangeGlyphSetEvent>(_onChangeGlyphSetEvent);
  }

  /// Switch between waterfall / glyphs / weights
  void _onChangeSpecimenTabEvent(ChangeSpecimenTabEvent event, emit) {
    emit(state.copyWith(tabIndex: event.tabIndex));
  }

  /// Switch glyph set in the grid
  void _onChangeGlyphSetEvent(ChangeGlyphSetEvent event, emit) {
    emit(state.copyWith(glyphSetIndex: event.glyphSetIndex));
  }
}
