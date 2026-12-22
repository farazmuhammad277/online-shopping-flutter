import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/product/entity/product_color_entity.dart';

class ProductColorSelectionState extends Equatable{
  final List<ProductColorsEntity> colors;
  final ProductColorsEntity? selectColors;
  ProductColorSelectionState({required this.colors, this.selectColors});

  ProductColorSelectionState copyWith({List<ProductColorsEntity>? colors,ProductColorsEntity? selectColors}){
    return ProductColorSelectionState(colors:colors??this.colors,
    selectColors: selectColors??this.selectColors);
  }
  @override
  List<Object?> get props => [colors,selectColors];
}

