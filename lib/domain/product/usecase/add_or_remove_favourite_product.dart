import 'package:dartz/dartz.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/product.dart';

class AddOrRemoveFavouriteProductUseCase extends UseCase<Either, ProductEntity> {
  @override
  Future<Either> call({ProductEntity? params}) {
    return s1<ProductRepository>().addOrRemoveFavouriteProduct(params!);
  }
}