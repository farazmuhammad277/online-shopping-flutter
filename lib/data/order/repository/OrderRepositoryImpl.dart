import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/order/data_source/order_firebase_services.dart';
import 'package:online_shopping/data/order/models/add_to_cart_req.dart';
import 'package:online_shopping/data/order/models/order_registration_req.dart';
import 'package:online_shopping/domain/order/repository/order.dart';

import '../../../service_locator.dart';
import '../models/order.dart';
import '../models/product_ordered.dart';

class Orderrepositoryimpl extends OrderRepository{
  @override
  Future<Either<dynamic, dynamic>> addToCart(AddToCartReq addToCartReq)  {
   return s1<OrderFirebaseServices>().addToCart(addToCartReq);
  }

  @override
  Future<Either<dynamic, dynamic>> getCartProducts() async{
    var returnData = await s1<OrderFirebaseServices>().getCartProducts();
    return returnData.fold(
          (error) {
        return Left(error);
      },
          (data) {
        return Right(
          List.from(
            data,
          ).map((e) => ProductOrderedModel.fromJson(e).toEntity()).toList(),
        );
      },
    );  }

  @override
  Future<Either<dynamic, dynamic>> removeCartProduct(String id) async{
    var returnData = await s1<OrderFirebaseServices>().removeCartProduct(id);
    return returnData.fold(
          (error) {
        return left(error);
      },
          (message) {
        return Right(
         message);
      },
    );  }

  @override
  Future<Either<dynamic, dynamic>> orderRegistration(OrderRegistrationReq order)async {
    var returnData = await s1<OrderFirebaseServices>().orderRegistration(order);
    return returnData.fold(
          (error) {
        return left(error);
      },
          (message) {
        return Right(
            message);
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> getOrders() async{
    try {
      var returnData =
          await s1<OrderFirebaseServices>().getOrders();

      return returnData.fold(
            (error) => Left(error),
            (data) {
          final products = List.from(data)
              .map((e) => OrderModel.fromJson(e).toEntity())
              .toList();
          return Right(products);
        },
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

}