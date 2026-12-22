import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/order/models/order_registration_req.dart';

import '../../../core/usecase/usecase.dart';
import '../../../service_locator.dart';
import '../repository/order.dart';

class OrderRegistrationUsecase extends UseCase<Either,OrderRegistrationReq> {
  @override
  Future<Either> call({OrderRegistrationReq? params})async {
    // We pass the entity to the repository to be saved
    return s1<OrderRepository>().orderRegistration(params!);
  }
}