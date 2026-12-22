import 'package:equatable/equatable.dart';

class SelectAgeState extends Equatable {
  final String? selectAge;

  SelectAgeState({this.selectAge});

  SelectAgeState copyWith({String? selectAge}) {
    return SelectAgeState(selectAge: selectAge ?? this.selectAge);
  }

  @override
  // TODO: implement props
  List<Object?> get props => [selectAge];
}
