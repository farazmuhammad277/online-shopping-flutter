import 'package:equatable/equatable.dart';

abstract class AgeselectionEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SelectAge extends AgeselectionEvent {
  final String age;

  SelectAge({required this.age});
  @override
  // TODO: implement props
  List<Object?> get props => [age];
}
