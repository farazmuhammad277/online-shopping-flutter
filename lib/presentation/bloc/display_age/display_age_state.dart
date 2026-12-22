import 'package:equatable/equatable.dart';

enum AppStatus { loading, success, fail }

class DisplayAgeState extends Equatable {
  final List<String> age;
  final AppStatus status;
  final String message;

  DisplayAgeState({
    this.age = const [],
    this.status = AppStatus.loading,
    this.message = "",
  });

  DisplayAgeState copyWith({
    List<String>? age,
    AppStatus? status,
    String? message,
  }) {
    return DisplayAgeState(
      age: age ?? this.age,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [age, status, message];
}
