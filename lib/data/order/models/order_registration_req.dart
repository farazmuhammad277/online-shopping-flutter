import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:online_shopping/data/order/models/product_ordered.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';

class OrderRegistrationReq {
final List<ProductOrderedEntity> products;
final int itemCount;
final double totalPrice;
final Timestamp createdDate;
final String shippingAddress;

OrderRegistrationReq({
required this.products,
required this.itemCount,
required this.totalPrice,
required this.createdDate,
required this.shippingAddress});



  Map<String, dynamic> toJson() {
    return {
      'products': products.map((item) => item.fromEntity().toJson()).toList(),
      'itemCount': itemCount,
      'totalPrice': totalPrice,
      'createdDate': createdDate,
      "shippingAddress":shippingAddress
    };
  }}

