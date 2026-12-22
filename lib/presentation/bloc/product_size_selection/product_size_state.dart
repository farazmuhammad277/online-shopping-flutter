 import 'package:equatable/equatable.dart';

class ProductSizeState extends Equatable {
  final List<String> loadSizes;
  final String? selectSizes;
  const ProductSizeState({ this.selectSizes,required this.loadSizes});

  ProductSizeState copyWith({List<String>? loadSizes, String? selectSizes}){
    return ProductSizeState(
        loadSizes: loadSizes??this.loadSizes,
    selectSizes: selectSizes??this.selectSizes);
  }

  @override
  List<Object?> get props => [loadSizes,selectSizes];
}

