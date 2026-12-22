import 'package:equatable/equatable.dart';

import '../../../domain/category/enitity/category.dart';

enum AppStatus { loading, success, failure }

class CategoryState extends Equatable {
  final List<CategoryEntity> categoryInfo;
  final AppStatus status;
  final String message;

  CategoryState({
    this.categoryInfo = const [],
    this.status = AppStatus.loading,
    this.message = "",
  });

  CategoryState copyWith({
    List<CategoryEntity>? categoryInfo,
    AppStatus? status,
    String? message,
  }) {
    return CategoryState(
      categoryInfo: categoryInfo ?? this.categoryInfo,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [categoryInfo, status, message];
}
