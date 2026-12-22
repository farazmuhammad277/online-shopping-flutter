import 'package:cloud_firestore/cloud_firestore.dart';

import '../../../domain/order/entities/order_status.dart';

class OrderStatusModel {
  final String title;
  final bool done;
  final Timestamp createDate;

  OrderStatusModel({
    required this.title,
    required this.done,
    required this.createDate});

  // region CFN jsonMethods

  factory OrderStatusModel.fromJson(Map<String, dynamic> json) {
    return OrderStatusModel(
      title: json['title'] as String,
      done: json['done'] as bool,
      createDate: json['createDate'] as Timestamp
    );
  }
    // endregion CFN jsonMethods
}

extension OrderXStatusModel on OrderStatusModel {
OrderStatusEntity toEntity() {
  return OrderStatusEntity(
      title:title,
      createdDate: createDate.toDate(),
       done: done);
}}