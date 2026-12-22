 import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

class FavoriteIconEvent extends Equatable{
  const FavoriteIconEvent();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class CheckIsFavoriteEvent extends FavoriteIconEvent{

  final String productId;

  CheckIsFavoriteEvent({required this.productId});
  @override
  // TODO: implement props
  List<Object?> get props => [productId];

}

 class ToggleFavoriteIconEvent extends FavoriteIconEvent{
   final ProductEntity product;

   ToggleFavoriteIconEvent({required this.product});
   @override
   // TODO: implement props
   List<Object?> get props => [product];
 }
