import 'package:bloc/bloc.dart';

import '../../../domain/auth/usecase/get_ages.dart';
import '../../../service_locator.dart';
import 'display_age_event.dart';
import 'display_age_state.dart';

class DisplayAgeBloc extends Bloc<DisplayAgeEvent, DisplayAgeState> {
  DisplayAgeBloc() : super(DisplayAgeState()) {
    on<DisplayAge>(_displayAge);
  }

  Future<void> _displayAge(
    DisplayAge event,
    Emitter<DisplayAgeState> emit,
  ) async {
    emit(DisplayAgeState(status: AppStatus.loading));

    final result = await s1<GetAgesUseCase>().call();

    result.fold(
      (message) {
        emit(DisplayAgeState(status: AppStatus.fail, message: message));
      },
      (data) {
        print("🔥 AGES FROM FIREBASE: $data"); // DEBUG

        emit(
          DisplayAgeState(
            status: AppStatus.success,
            age: data,
            message: "Success",
          ),
        );
      },
    );
  }
}
