
import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/order/models/add_to_cart_req.dart';
import 'package:online_shopping/domain/order/repository/order.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';

class GetCartProductsUsecase extends UseCase<Either,dynamic> {
  @override
  Future<Either> call({dynamic params})async {
    // We pass the entity to the repository to be saved
    return s1<OrderRepository>().getCartProducts();
  }
}