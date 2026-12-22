

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:equatable/equatable.dart';

import '../../../domain/order/entities/order_entity.dart';
enum AppStatus { initial,loading, success, fail }

class OrderDisplayState extends Equatable {
  final List<OrderEntity> productOrder;
  final AppStatus status;

  OrderDisplayState({required this.productOrder, required this.status});

  OrderDisplayState copyWith({List<OrderEntity>? productOrder, AppStatus? status}){
    return OrderDisplayState(
        productOrder: productOrder??this.productOrder,
        status: status??this.status);
  }

  @override
  List<Object?> get props => [status,productOrder];
}
