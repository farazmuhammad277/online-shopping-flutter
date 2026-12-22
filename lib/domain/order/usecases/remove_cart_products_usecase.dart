import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/order.dart';

class RemoveCartProductsUsecase extends UseCase<Either,dynamic> {
  @override
  Future<Either> call({dynamic params})async {
    // We pass the entity to the repository to be saved
    return s1<OrderRepository>().removeCartProduct(params!);
  }
}