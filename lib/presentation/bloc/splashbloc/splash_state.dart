part of 'splash_bloc.dart';

enum SplashStatus { DisplaySplash, Authenticated, UnAuthenticated }

class SplashState extends Equatable {
  final SplashStatus status;
  SplashState({required this.status});

  SplashState copyWith({SplashStatus? status}) {
    return SplashState(status: status ?? this.status);
  }

  @override
  List<Object?> get props => [status];
}
