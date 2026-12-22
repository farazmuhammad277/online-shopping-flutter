import 'package:bloc/bloc.dart';
import 'package:online_shopping/presentation/bloc/AgeSelectionBloc/ageselection_state.dart';

import 'ageselection_event.dart';

class AgeselectionBloc extends Bloc<AgeselectionEvent, SelectAgeState> {
  AgeselectionBloc() : super(SelectAgeState()) {
    on<SelectAge>(_chooseAge);
  }

  void _chooseAge(SelectAge event, Emitter<SelectAgeState> emit) {
    emit(state.copyWith(selectAge: event.age));
  }
}
