import 'dart:async';
import 'package:online_shopping/domain/order/usecases/add_to_cart_usecase.dart';
import 'package:online_shopping/domain/order/usecases/order_registration.dart';
import '../../../domain/auth/usecase/send_password_reset_email.dart';
import '../../../domain/auth/usecase/signin.dart';
import '../../../domain/auth/usecase/signup.dart';
import '../../../service_locator.dart';
import 'button_event.dart';
import 'button_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart'; // Make sure this import is at the top!

// Cleaned up the terminal typo and misspelled 'Bloc' here:
class ButtonBloc extends Bloc<ButtonEvent, ButtonState> {
  ButtonBloc() : super(ButtonState()) {
    on<SignUpEvent>(_signUpEvent);
    on<LoginEvent>(_logInEvent);
    on<SendPasswordResetEmailEvent>(_sendPasswordReset);
    on<AddToCartButtonEvent>(_addToCartButtonEvent);
    on<CheckOutButtonEvent>(_checkOutButtonEvent);


  }

  Future<void> _signUpEvent(
      SignUpEvent event,
      Emitter<ButtonState> emit,
      ) async {
    emit(state.copyWith(status: ButtonStatus.loading));

    try {
      final signupUseCase = s1<SignupUsecase>();

      final result = await signupUseCase.call(params: event.user);

      result.fold(
            (error) {
          emit(state.copyWith(status: ButtonStatus.fail, message: error));
        },
            (_) {
          emit(
            state.copyWith(
              status: ButtonStatus.success,
              message: "Register Successfully",
            ),
          );
        },
      );
    } catch (e) {
      emit(state.copyWith(status: ButtonStatus.fail, message: e.toString()));
    }
  }

  Future<void> _logInEvent(LoginEvent event, Emitter<ButtonState> emit) async {
    emit(state.copyWith(status: ButtonStatus.loading));

    try {
      final loginUseCase = s1<SigninUsecase>();

      final result = await loginUseCase.call(params: event.user);

      result.fold(
            (error) {
          emit(state.copyWith(status: ButtonStatus.fail, message: error));
        },
            (_) {
          emit(
            state.copyWith(
              status: ButtonStatus.success,
              message: "Login Successfully",
            ),
          );
        },
      );
    } catch (e) {
      emit(state.copyWith(status: ButtonStatus.fail, message: e.toString()));
    }
  }

  Future<void> _sendPasswordReset(
      SendPasswordResetEmailEvent event,
      Emitter<ButtonState> emit,
      ) async {
    emit(state.copyWith(status: ButtonStatus.loading));

    try {
      final resetPassword = s1<SendPasswordResetEmailCase>();

      final result = await resetPassword.call(params: event.email);

      result.fold(
            (error) {
          emit(state.copyWith(status: ButtonStatus.fail, message: error));
        },
            (_) {
          emit(
            state.copyWith(
              status: ButtonStatus.success,
              message: "Password Reset Successfully",
            ),
          );
        },
      );
    } catch (e) {
      emit(state.copyWith(status: ButtonStatus.fail, message: e.toString()));
    }
  }

  FutureOr<void> _addToCartButtonEvent(AddToCartButtonEvent event, Emitter<ButtonState> emit)async {
    emit (state.copyWith(status: ButtonStatus.loading));
    try {
      final addToCartUseCase = s1<AddToCartUsecase>();

      final result = await addToCartUseCase.call(params: event.addToCartReq);

      result.fold(
            (error) {
          emit(state.copyWith(status: ButtonStatus.fail, message: error));
        },
            (_) {
          emit(
            state.copyWith(
              status: ButtonStatus.success,
              message: "Add To Cart Successfully",
            ),
          );
        },
      );
    } catch (e) {
      emit(state.copyWith(status: ButtonStatus.fail, message: e.toString()));

    }
  }

  FutureOr<void> _checkOutButtonEvent(
      CheckOutButtonEvent event, Emitter<ButtonState> emit)async {
    emit(state.copyWith(status: ButtonStatus.loading));
    try{
      final orderRegistrationUseCase=s1<OrderRegistrationUsecase>();
      final result=await orderRegistrationUseCase.call(params:event.orderRegistrationReq);
      result.fold((error){
        emit(state.copyWith(status: ButtonStatus.fail));
      }, (_){
        emit(state.copyWith(status: ButtonStatus.success,message: "Check Out Succesfully"));
      });
    }catch(e){
      emit(state.copyWith(status: ButtonStatus.fail,message: e.toString()));

    }

  }
  }
