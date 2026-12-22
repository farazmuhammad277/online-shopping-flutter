import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_event.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_state.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/data/order/models/order_registration_req.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';
import 'package:online_shopping/presentation/pages/cart/order_placed_page.dart';

import '../../../common/helper/cart/cart.dart';
import '../../../common/widget/reactive_button.dart';

class CheckoutPage extends StatelessWidget {
  final List<ProductOrderedEntity> products;
   CheckoutPage({super.key,required this.products});
   final TextEditingController _textField=TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(
        title:
      Text("Check Out",),),
      body: BlocProvider(
        create: (_)=>ButtonBloc(),
        child: BlocListener<ButtonBloc,ButtonState>(
listener: (context,state){
          if(state.status==ButtonStatus.success)
        {
          AppNavigator.pushAndRemove(context, OrderPlacedPage(),);
          ScaffoldMessenger.of(context).showSnackBar(
              const SnackBar(content: Text("Order Placed Successfully!")));
        }else if (state.status == ButtonStatus.fail) {
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(content: Text(state.message)),
            );
          }
},
child: Padding(
          padding: const EdgeInsets.all(12.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _addressField(context),
              Builder(
                builder: (context) {
                  return BasicReactiveButton(
                    color: Colors.green,
                    content: Container(
                      padding: const EdgeInsets.symmetric(horizontal: 8),
                      child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                      Text(
                      '\$${CartHelper.calculateCartTotal(products)}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontWeight: FontWeight.bold,
                          fontSize: 16
                      ),
                    ),
                      const Text(
                        'Place Order',
                        style: TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w400,
                            fontSize: 16
                        ))]
                          )),onPressed: () {
                      context.read<ButtonBloc>().add(
                          CheckOutButtonEvent(orderRegistrationReq: OrderRegistrationReq(
                          products: products, itemCount: products.length,
                          totalPrice: CartHelper.calculateCartSubtotal(products), createdDate: Timestamp.now(),
                          shippingAddress: _textField.text),

                      ));
                  },

                          );
                }
              ),])
            ),
      )));
  }
  Widget _addressField(BuildContext context){
    return TextField(
      controller: _textField,
      minLines: 2,
      maxLines: 4,
      decoration: InputDecoration(
          hintText: "Shipping Address"
      ),

    );
  }

}
