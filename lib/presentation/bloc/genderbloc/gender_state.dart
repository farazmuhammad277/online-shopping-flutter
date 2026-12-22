import 'package:equatable/equatable.dart';

class GenderState extends Equatable {
  final String? selectGender;

  GenderState({this.selectGender});

  GenderState copyWith({String? selectGender}) {
    return GenderState(selectGender: selectGender ?? this.selectGender);
  }

  @override
  List<Object?> get props => [selectGender];
}
