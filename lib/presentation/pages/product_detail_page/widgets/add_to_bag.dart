import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_event.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_state.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/helper/product/product_price.dart';
import 'package:online_shopping/common/widget/button.dart';
import 'package:online_shopping/common/widget/reactive_button.dart';
import 'package:online_shopping/core/usecase/usecase.dart';
import 'package:online_shopping/data/order/models/add_to_cart_req.dart';
import 'package:online_shopping/domain/product/entity/product_color_entity.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_event.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_state.dart';
import 'package:bloc/bloc.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_bloc.dart';
import 'package:online_shopping/presentation/pages/cart/cart.dart';


class AddToBag extends StatelessWidget {
  final ProductEntity productEntity;

  const AddToBag({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return BlocListener<ButtonBloc,ButtonState>(
      listener: (BuildContext context, ButtonState state) {
        if(state.status==ButtonStatus.success){
          AppNavigator.push(context, CartPage());

        }
        if(state.status==ButtonStatus.fail){
          ScaffoldMessenger.of(
            context,
          ).showSnackBar(SnackBar(content: Text(state.message)));
        }
      },
      child: BasicReactiveButton(onPressed: () {
        double unitPrice = ProductPriceHelper.provideCurrentPrice(productEntity);
        final quantity = context.read<ProductQuantityBloc>().state.quantity;
        final productSize = context.read<ProductSizeBloc>().state.selectSizes;
        final totalPrice = unitPrice * quantity;
        final selectedColor = context.read<ProductColorSelectionBloc>().state.selectColors;



        context.read<ButtonBloc>().add(AddToCartButtonEvent(addToCartReq:AddToCartReq(
            productId:productEntity.productId,
            productTitle: productEntity.title,
            productQuantity: context.read<ProductQuantityBloc>().state.quantity,
            productColor:selectedColor!.title,
            productSize: productSize!,
            productPrice:unitPrice,
            totalPrice: totalPrice,
            productImage:productEntity.images[0],
            createdDate: Timestamp.now())
        ));
      },
        content: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            BlocBuilder<ProductQuantityBloc, ProductQuantityState>(
              builder: (context, state) {
                var price=ProductPriceHelper.provideCurrentPrice(productEntity) * state.quantity;
                return Text("\$${price.toString()}",
                  style: TextStyle(color: Colors.white),);
              },
            ),
            Text("Add To Bag",
              style: TextStyle(color: Colors.white),),


          ],
        ),
      ),
    );
  }
}
