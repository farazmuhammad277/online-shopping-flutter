import 'package:json_annotation/json_annotation.dart';

import '../../../domain/category/enitity/category.dart';

part 'category_model.g.dart';

@JsonSerializable()
class CategoryModel {
  final String? title;
  final String? categoryId;
  final String? image;

  CategoryModel({this.title, this.categoryId, this.image});

  factory CategoryModel.fromJson(Map<String, dynamic> json) =>
      _$CategoryModelFromJson(json);

  Map<String, dynamic> toJson() => _$CategoryModelToJson(this);
}

extension CategoryXModel on CategoryModel {
  CategoryEntity toEntity() {
    return CategoryEntity(
      title: title ?? "",
      image: image ?? "",
      categoryId: categoryId ?? '',
    );
  }
}
