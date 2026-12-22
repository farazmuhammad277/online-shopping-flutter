import 'dart:convert';

import 'package:json_annotation/json_annotation.dart';

// Assuming ProductColorsEntity is defined here, fix this path if it shows red:
import '../../../domain/product/entity/product_color_entity.dart';

part 'colors.g.dart';

@JsonSerializable()
class ProductColorsModel {
  // Keeping 'title' and 'hexCode' exactly as your data source defines them
  late String title;
  late String hexCode;

  ProductColorsModel();

  factory ProductColorsModel.fromJson(Map<String, dynamic> json) =>
      _$ProductColorsModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductColorsModelToJson(this);

  @override
  String toString() {
    return jsonEncode(this);
  }
}

// ─── THE MISSING EXTENSION BLOCK ───
extension ProductColorsXModel on ProductColorsModel {
  ProductColorsEntity toEntity() {
    return ProductColorsEntity(
      // Maps your model's 'title' to your entity's expected 'colorName' field
      hexCode: hexCode,
      title: title,
    );
  }
}
extension ProductColorsXEntity on ProductColorsEntity {
  ProductColorsModel fromEntity() {
    return ProductColorsModel()
      ..title = title
      ..hexCode = hexCode;
  }
}
