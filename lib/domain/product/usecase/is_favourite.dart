import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/product.dart';

class IsFavouriteUseCase extends UseCase<bool, String> {
  @override
  Future<bool> call({String? params}) {
    return s1<ProductRepository>().isFavourite(params!);
  }
}