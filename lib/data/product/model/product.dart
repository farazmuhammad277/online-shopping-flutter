import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:json_annotation/json_annotation.dart';
import 'package:online_shopping/data/product/model/colors.dart';

import '../../../domain/product/entity/product_entity.dart';

part 'product.g.dart';

class TimestampConverter implements JsonConverter<Timestamp, Timestamp> {
  const TimestampConverter();

  @override
  Timestamp fromJson(Timestamp json) => json;

  @override
  Timestamp toJson(Timestamp object) => object;
}

@JsonSerializable(explicitToJson: true)
@TimestampConverter() // Uses our converter for this class configuration
class ProductModel {
  final String categoryId;
  final List<ProductColorsModel> colors;
  final Timestamp createdDate;
  final double discountedPrice;
  final int gender;
  final List<String> images;
  final double price;
  final List<String> sizes;
  final String productId;
  final int salesNumber;
  final String title;

  ProductModel({
    required this.categoryId,
    required this.colors,
    required this.createdDate,
    required this.discountedPrice,
    required this.gender,
    required this.images,
    required this.price,
    required this.sizes,
    required this.productId,
    required this.salesNumber,
    required this.title,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}

extension ProductXModel on ProductModel {
  ProductEntity toEntity() {
    return ProductEntity(
      title: title,
      images: images,
      categoryId: categoryId,
      colors: colors.map((e) => e.toEntity()).toList(),
      createdDate: createdDate,
      discountedPrice: discountedPrice,
      gender: gender,
      price: price,
      sizes: sizes,
      productId: productId,
      salesNumber: salesNumber,
    );
  }
}
extension ProductXEntity on ProductEntity {
  ProductModel fromEntity() {
    return ProductModel(
      title: title,
      images: images,
      categoryId: categoryId,
      colors: colors.map((e) => e.fromEntity()).toList(),
      createdDate: createdDate,
      discountedPrice: discountedPrice,
      gender: gender,
      price: price,
      sizes: sizes,
      productId: productId,
      salesNumber: salesNumber,
    );
  }
}