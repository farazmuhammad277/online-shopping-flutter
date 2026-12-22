import 'package:equatable/equatable.dart';

abstract class GenderEvent extends Equatable {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SelectGender extends GenderEvent {
  final String gender;

  SelectGender({required this.gender});
  @override
  // TODO: implement props
  List<Object?> get props => [gender];
}
