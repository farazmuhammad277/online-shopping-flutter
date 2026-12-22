import 'package:online_shopping/domain/order/entities/product_ordered.dart';

class CartHelper {
  static double calculateCartSubtotal(List<ProductOrderedEntity> products){
    double subtotalPrice=0;
    for( var item in products){
      subtotalPrice=subtotalPrice+item.totalPrice;


    }
    return subtotalPrice.toDouble();
  }
  static double calculateCartTotal(
      List<ProductOrderedEntity> products, {
        double shippingCost = 10.0,
        double tax = 0.0,
      }) {
    return calculateCartSubtotal(products) + shippingCost + tax;
  }
}