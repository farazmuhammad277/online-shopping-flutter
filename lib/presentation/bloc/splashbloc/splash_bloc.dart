import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:equatable/equatable.dart';
import 'package:online_shopping/presentation/bloc/splashbloc/splash_event.dart';

import '../../../domain/auth/usecase/is_logged_in.dart';
import '../../../service_locator.dart';

part 'splash_state.dart';

class SplashBloc extends Bloc<SplashEvent, SplashState> {
  SplashBloc() : super(SplashState(status: SplashStatus.DisplaySplash)) {
    on<CheckSplash>(_displaySplash);
  }

  FutureOr<void> _displaySplash(
    CheckSplash event,
    Emitter<SplashState> emit,
  ) async {
    await Future.delayed(Duration(seconds: 2));
    var isLoggedIn = await s1<isLoggedInUseCase>().call();
    // bool isLoggedIn = false;
    if (isLoggedIn) {
      emit(state.copyWith(status: SplashStatus.Authenticated));
    } else {
      emit(state.copyWith(status: SplashStatus.UnAuthenticated));
    }
  }
}
