
import 'package:equatable/equatable.dart';

abstract class ProductQuantityEvent extends Equatable {
  const ProductQuantityEvent();
  @override
  List<Object?> get props => [];
}

class ProductIncrementQuantity extends ProductQuantityEvent{

}

class ProductDecrementQuantity extends ProductQuantityEvent{

}
