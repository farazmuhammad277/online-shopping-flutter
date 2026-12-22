
import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/product.dart';

class GetProductByTitleUseCase extends UseCase<Either, String> {
  @override
  Future<Either> call({dynamic params}) {
    return s1<ProductRepository>().getProductByTitle(params!);
  }
}