import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:online_shopping/data/order/models/order_status.dart';
import 'package:online_shopping/data/order/models/product_ordered.dart';
import 'package:online_shopping/domain/order/entities/order_entity.dart';

class OrderModel {
  final List<ProductOrderedModel> products;
  final int itemCount;
  final double totalPrice;
  final Timestamp createdDate;
  final String shippingAddress;
  final String code;
  final List<OrderStatusModel> orderStatus;


  OrderModel({
    required this.products,
    required this.itemCount,
    required this.totalPrice,
    required this.createdDate,
    required this.shippingAddress,
    required this.code,
    required this.orderStatus
  });

  // region CFN jsonMethods

  factory OrderModel.fromJson(Map<String, dynamic> json) {
    return OrderModel(
      products: ((json['products'] as List?) ?? const []).map((item) => ProductOrderedModel.fromJson(item as Map<String, dynamic>)).toList(),
      itemCount: (json['itemCount'] as num?)?.toInt() ?? 0,             // 👈 تبدیلی یہاں ہے
      totalPrice: (json['totalPrice'] as num?)?.toDouble() ?? 0.0,      // 👈 تبدیلی یہاں ہے
      createdDate: json['createdDate'] as Timestamp? ?? Timestamp.now(),
      shippingAddress: json['shippingAddress'] as String? ?? '',
      code: json['code'] as String? ?? '',
      orderStatus:  ((json['orderStatus'] as List?) ?? const []).map((item) =>
          OrderStatusModel.fromJson(item as Map<String, dynamic>)).toList(),
    );
  }
}

extension OrderedXModel on OrderModel {
OrderEntity toEntity() {
  return OrderEntity(
      products: products.map((e)=>e.toEntity()).toList(),
      itemCount: itemCount,
      totalPrice: totalPrice,
      createdDate: createdDate.toDate(),
      shippingAddress:shippingAddress,
    code: code,
    orderStatus: orderStatus.map((e)=>e.toEntity()).toList()



  );
}}