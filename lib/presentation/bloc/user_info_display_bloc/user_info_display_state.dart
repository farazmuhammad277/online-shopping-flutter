import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/auth/entity/user.dart';

enum InfoStatus { Initial, loading, Failure, Success }

class UserInfoDisplayState extends Equatable {
  final UserEntity? userInfo;
  final InfoStatus status;
  final String message;

  UserInfoDisplayState({
    this.userInfo,
    this.status = InfoStatus.loading,
    this.message = "",
  });

  UserInfoDisplayState copyWith({
    UserEntity? userInfo,
    InfoStatus? status,
    String? message,
  }) {
    return UserInfoDisplayState(
      userInfo: userInfo ?? this.userInfo,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [userInfo, status, message];
}
