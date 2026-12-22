import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../domain/order/entities/product_ordered.dart';

class ProductOrderedModel {
  final String productId;
  final String productTitle;
  final int productQuantity;
  final String productColor;
  final String productSize;
  final double productPrice;
  final double totalPrice;
  final String productImage;
  final Timestamp createdDate;

  ProductOrderedModel({
    required this.productId,
    required this.productTitle,
    required this.productQuantity,
    required this.productColor,
    required this.productSize,
    required this.productPrice,
    required this.totalPrice,
    required this.productImage,
    required this.createdDate});

// region CFN jsonMethods
  Map<String, dynamic> toJson() {
    return {
      'productId': productId,
      'productTitle': productTitle,
      'productQuantity': productQuantity,
      'productColor': productColor,
      'productSize': productSize,
      'productPrice': productPrice,
      'totalPrice': totalPrice,
      'productImage': productImage,
      'createdDate': createdDate,
    };
  }
// endregion CFN jsonMethods


  factory ProductOrderedModel.fromJson(Map<String, dynamic> json) {
    return ProductOrderedModel(
      productId: json['productId'] as String? ?? '',
      productTitle: json['productTitle'] as String? ?? '',
      productQuantity: (json['productQuantity'] as num?)?.toInt() ?? 0, // 👈 تبدیلی یہاں ہے
      productColor: json['productColor'] as String? ?? '',
      productSize: json['productSize'] as String? ?? '',
      productPrice: (json['productPrice'] as num?)?.toDouble() ?? 0.0,  // 👈 تبدیلی یہاں ہے
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,      // 👈 تبدیلی یہاں ہے
      productImage: json['productImage'] as String? ?? '',
      createdDate: json['createdDate'] as Timestamp? ?? Timestamp.now(),
    );
  }}


  extension ProductOrderedXModel on ProductOrderedModel {
  ProductOrderedEntity toEntity() {
    return ProductOrderedEntity(
     productId:productId,
      productSize:productSize,
      productColor:productColor,
      productImage:productImage,
      productPrice:productPrice,
      productQuantity:productQuantity,
      productTitle:productTitle,
      createdDate:createdDate,
        totalPrice: totalPrice
    );
  }

}
extension ProductOrderedXEntity on ProductOrderedEntity{
  ProductOrderedModel fromEntity() {
    return ProductOrderedModel(
        productId:productId,
        productSize:productSize,
        productColor:productColor,
        productImage:productImage,
        productPrice:productPrice,
        productQuantity:productQuantity,
        productTitle:productTitle,
        createdDate:createdDate,
        totalPrice: totalPrice
    );
  }}
