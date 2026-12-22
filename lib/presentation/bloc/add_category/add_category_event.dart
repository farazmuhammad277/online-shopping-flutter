import 'package:equatable/equatable.dart';

abstract class AddCategoryEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class PickCategoryImageEvent extends AddCategoryEvent {}

class SubmitCategoryEvent extends AddCategoryEvent {
  final String title;
  final String categoryId;

  SubmitCategoryEvent({required this.title, required this.categoryId});

  @override
  List<Object?> get props => [title, categoryId];
}
