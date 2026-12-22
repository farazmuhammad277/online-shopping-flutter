import 'package:dartz/dartz.dart';
import 'package:online_shopping/core/usecase/usecase.dart';
import 'package:online_shopping/domain/product/repository/product.dart';

import '../../../service_locator.dart';

class GetNewInUseCase extends UseCase<Either, dynamic> {
  @override
  Future<Either> call({dynamic params}) {
    return s1<ProductRepository>().getNewIn();
  }
}
