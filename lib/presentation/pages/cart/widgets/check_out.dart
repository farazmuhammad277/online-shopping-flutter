import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/cart/cart.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';

import '../../../../common/helper/navigator/app_navigator.dart';
import '../../../../common/helper/product/product_price.dart';
import '../../../../common/widget/button.dart';
import '../checkout_page.dart';

class CheckOut extends StatelessWidget {
  final List<ProductOrderedEntity> products;
  const CheckOut({super.key,required this.products});

  @override
  Widget build(BuildContext context) {
    double subtotal = CartHelper.calculateCartSubtotal(products);
    double shippingCost = 10.0;
    double total = subtotal + shippingCost;
    return Container(
      padding: EdgeInsetsGeometry.all(16),
      height:MediaQuery.of(context).size.height / 3.5 ,
    color: AppColors.background,
    child: Column(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
          Text("SubTotal",
            style: TextStyle(color: Colors.grey,
                fontSize: 16),),
          Text("\$${CartHelper.calculateCartSubtotal(products).toString()}",
            style: TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.bold),),

        ],)
        ,Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text("Shipping Cost",
              style: TextStyle(color: Colors.grey,
                  fontSize: 16),),
            Text("\$${10}",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold),),
          ],
        ),


        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text("Tax",
              style: TextStyle(color: Colors.grey,
                  fontSize: 16),),
            Text("\$0.0",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold),),
          ],
        ),


        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,

          children: [
            Text("Total",
              style: TextStyle(color: Colors.grey,
                  fontSize: 16),),
            Text("\$${total}",
              style: TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold),),
          ],
        ),


        BasicAppButton(
          onPressed: (){
            AppNavigator.push(context, CheckoutPage(products:products,));
          },
          title: 'Checkout',
        ),



      ],
    ),);
  }
}
