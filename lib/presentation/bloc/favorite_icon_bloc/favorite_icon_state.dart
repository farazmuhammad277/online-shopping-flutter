import 'package:equatable/equatable.dart';
class FavoriteIconState extends Equatable {
  final bool favoriteIcon;

 const FavoriteIconState({ this.favoriteIcon=false});

  FavoriteIconState copyWith({bool? favoriteIcon}){
    return FavoriteIconState(favoriteIcon: favoriteIcon??this.favoriteIcon);
  }

  @override
  List<Object?> get props => [favoriteIcon];
}
