import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_shopping/core/configs/assets/app_vectors.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';
import 'package:online_shopping/presentation/bloc/cart_products_display_bloc/cart_product_display_bloc.dart';
import 'package:online_shopping/presentation/bloc/cart_products_display_bloc/cart_product_display_event.dart';
import 'package:online_shopping/presentation/bloc/cart_products_display_bloc/cart_product_display_state.dart';
import 'package:online_shopping/presentation/pages/cart/widgets/check_out.dart';
import 'package:online_shopping/presentation/pages/cart/widgets/product_order_card.dart';

import '../../../service_locator.dart';

class CartPage extends StatelessWidget {

  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Cart Page"),),
      body: BlocProvider<CartProductDisplayBloc>(
        create: (context)=>s1<CartProductDisplayBloc>()..add(CartProductDisplayEvent()),
        child:BlocBuilder<CartProductDisplayBloc,CartProductDisplayState>(builder: (context,state) {
          if (state.appStatus == AppStatus.loading) {
            return Center(child: CircularProgressIndicator(),);
          }
          if (state.appStatus == AppStatus.success) {
            return state.productsOrderedEntity.isEmpty?_cartisEmpty():
          Stack(

              children:[
                    _products(state.productsOrderedEntity),

                    Align(
                    alignment:Alignment.bottomCenter ,
                  child: CheckOut(products: state.productsOrderedEntity,) ,

                  )



              ]
            );
          }
          if (state.appStatus == AppStatus.fail) {
            return Text("Try Again");
          }
          return Container();
        })));
  }}
Widget _products(List<ProductOrderedEntity> products){
  return ListView.separated(itemBuilder: (context,index){
    return  ProductOrderedCard(productOrderedEntity: products[index],);
  },
      separatorBuilder: ((context, index) => SizedBox(height: 20,)), itemCount: products.length);
}

Widget _cartisEmpty(){
  return Center(
    child: Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        SvgPicture.asset(AppVectors.cartBag),
        SizedBox(height: 20,),
        Padding(padding: EdgeInsets.all(6),
        child: Text("Cart is Empty",style: TextStyle(
          fontWeight: FontWeight.w300,
          fontSize: 20
        ),),)
      ],
    ),
  );
}
