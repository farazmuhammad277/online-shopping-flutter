import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

abstract class ProductSizeEvent extends Equatable{
  ProductSizeEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class LoadProductSizeEvent extends ProductSizeEvent{
  final List<String> loadSize;

  LoadProductSizeEvent(this.loadSize);
  @override
  // TODO: implement props
  List<Object?> get props => [loadSize];

}

class SelectProductSizeEvent extends ProductSizeEvent{
final String selectSize;
SelectProductSizeEvent(this.selectSize);
@override
  // TODO: implement props
  List<Object?> get props => [selectSize];

}