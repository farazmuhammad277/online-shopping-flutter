import 'package:online_shopping/domain/order/entities/order_status.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';

class OrderEntity {
  final List<ProductOrderedEntity> products;
  final int itemCount;
  final double totalPrice;
  final DateTime createdDate;
  final String shippingAddress;
  final String code;
  final List<OrderStatusEntity>  orderStatus;


  OrderEntity({
    required this.products,
    required this.itemCount,
    required this.totalPrice,
    required this.createdDate,
    required this.shippingAddress,
  required this.orderStatus,
  required this.code});
}