
 import 'package:equatable/equatable.dart';

class ProductQuantityState extends Equatable {
  final int quantity;
  const ProductQuantityState({this.quantity=1});

  ProductQuantityState copyWith({int? quantity}){
    return ProductQuantityState(
      quantity: quantity??this.quantity
    );
  }

  @override
  // TODO: implement props
  List<Object?> get props => [quantity];


}


