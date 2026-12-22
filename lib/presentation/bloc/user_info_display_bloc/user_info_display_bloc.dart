import 'package:bloc/bloc.dart';
import 'package:online_shopping/presentation/bloc/user_info_display_bloc/user_info_display_event.dart';
import 'package:online_shopping/presentation/bloc/user_info_display_bloc/user_info_display_state.dart';

import '../../../domain/auth/usecase/get_user.dart';
import '../../../service_locator.dart';

class UserInfoDisplayBloc
    extends Bloc<UserInfoDisplayEvent, UserInfoDisplayState> {
  UserInfoDisplayBloc() : super(UserInfoDisplayState()) {
    on<GetUserInfoEvent>(displayInfo);
  }
  Future<void> displayInfo(
    UserInfoDisplayEvent event,
    Emitter<UserInfoDisplayState> emitter,
  ) async {
    emit(state.copyWith(status: InfoStatus.loading));
    print("Event triggered");

    final result = await s1<GetUserUseCase>().call();

    print("Result received");
    result.fold(
      (error) {
        emit(
          UserInfoDisplayState(
            status: InfoStatus.Failure,
            message: error.toString(),
          ),
        );
      },
      (data) {
        emit(
          UserInfoDisplayState(
            status: InfoStatus.Success,
            userInfo: data,
            message: "success",
          ),
        );
      },
    );
  }
}
