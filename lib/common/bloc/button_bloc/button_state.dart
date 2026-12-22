import 'package:equatable/equatable.dart';

enum ButtonStatus { initial, loading, success, fail }

class ButtonState extends Equatable {
  final ButtonStatus status;
  final String message;

  ButtonState({this.status = ButtonStatus.initial, this.message = ""});

  ButtonState copyWith({ButtonStatus? status, String? message}) {
    return ButtonState(
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [status, message];
}
