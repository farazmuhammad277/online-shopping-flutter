import 'package:equatable/equatable.dart';

import '../../../domain/product/entity/product_entity.dart';

enum AppStatus { initial, loading, failure, success }

class ProductDisplayState extends Equatable {
  final List<ProductEntity>? productDIsplayInfo;
  final AppStatus status;
  final String message;

  const ProductDisplayState({
    this.productDIsplayInfo,
    this.status = AppStatus.initial,
    this.message = "",
  });

  ProductDisplayState copyWith({
    List<ProductEntity>? productDIsplayInfo, // ✅ Standardized name
    AppStatus? status,
    String? message,
  }) {
    return ProductDisplayState(
      productDIsplayInfo: productDIsplayInfo ?? this.productDIsplayInfo,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props => [productDIsplayInfo, status, message];
}