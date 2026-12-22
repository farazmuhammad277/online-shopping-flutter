import 'package:bloc/bloc.dart';

import 'gender_event.dart';
import 'gender_state.dart';

class GenderBloc extends Bloc<GenderEvent, GenderState> {
  GenderBloc() : super(GenderState()) {
    on<SelectGender>(_chooseEvent);
  }
  void _chooseEvent(SelectGender event, Emitter<GenderState> emit) {
    emit(state.copyWith(selectGender: event.gender));
  }
}
