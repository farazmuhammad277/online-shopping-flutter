import 'package:equatable/equatable.dart';

abstract class UserInfoDisplayEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class GetUserInfoEvent extends UserInfoDisplayEvent {}
