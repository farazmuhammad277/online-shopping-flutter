import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/product/entity/product_color_entity.dart';

abstract class ProductColorSelectionEvent extends Equatable{
  const ProductColorSelectionEvent();
  @override
  List<Object?> get props => [];
}

class LoadProductColorsEvent extends ProductColorSelectionEvent{
  final List<ProductColorsEntity> colors;
  const LoadProductColorsEvent(this.colors);
  @override
  // TODO: implement props
  List<Object?> get props => [colors];

}

class SelectColorsEvent extends ProductColorSelectionEvent{
  final ProductColorsEntity selectedColors;
  const SelectColorsEvent(this.selectedColors);
  @override
  // TODO: implement props
  List<Object?> get props => [selectedColors];

}