import 'package:dartz/dartz.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

abstract class ProductRepository {
  Future<Either> getTopSelling();
  Future<Either> getNewIn();
  Future<Either> getProductByCategoryId(String categoryId);
  Future<Either> getProductByTitle(String title);
  Future<Either> addOrRemoveFavouriteProduct(ProductEntity product);
  Future<bool> isFavourite(String productId);
  Future<Either> getFavouriteProducts();



}
