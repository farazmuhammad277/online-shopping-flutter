
import 'package:equatable/equatable.dart';

abstract class CartProductEvent extends Equatable{
  @override
  List<Object?> get props => [];
}
class CartProductDisplayEvent extends CartProductEvent{}
class CartProductRemoveEvent extends CartProductEvent{
  final String productId;

   CartProductRemoveEvent({required this.productId});

  @override
  List<Object?> get props => [productId];
}




