import 'package:equatable/equatable.dart';

abstract class SplashEvent extends Equatable {
  SplashEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class CheckSplash extends SplashEvent {}
