import 'package:cloud_firestore/cloud_firestore.dart';

class AddToCartReq {
final String productId;
final String productTitle;
final int productQuantity;
final String productColor;
final String productSize;
final double productPrice;
final double totalPrice;
final String productImage;
final Timestamp createdDate;

  AddToCartReq({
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

  factory AddToCartReq.fromJson(Map<String, dynamic> json) {
    return AddToCartReq(
      productId: json['productId'] as String,
      productTitle: json['productTitle'] as String,
      productQuantity: json['productQuantity'] as int,
      productColor: json['productColor'] as String,
      productSize: json['productSize'] as String,
      productPrice: json['productPrice'] as double,
      totalPrice: json['totalPrice'] as double,
      productImage: json['productImage'] as String,
      createdDate: json['createdDate'] as Timestamp
    );
  }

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
}

