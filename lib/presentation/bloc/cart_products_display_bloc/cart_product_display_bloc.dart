

import 'dart:async';
import 'package:dartz/dartz.dart';
import 'package:get_it/get_it.dart';


import 'package:bloc/bloc.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';
import 'package:online_shopping/domain/order/usecases/get_cart_products.dart';
import 'package:online_shopping/domain/order/usecases/remove_cart_products_usecase.dart';

import '../../../service_locator.dart';
import 'cart_product_display_event.dart';
import 'cart_product_display_state.dart';

class CartProductDisplayBloc extends Bloc<CartProductEvent, CartProductDisplayState> {
  CartProductDisplayBloc({required getCartProductsUsecase, required removeCartProductsUsecase}) : super(CartProductDisplayState(productsOrderedEntity: [])) {
    on<CartProductDisplayEvent>(_cartProductsDisplayEvent);
    on<CartProductRemoveEvent>(_cartProductRemoveEvent);

  }

  FutureOr<void> _cartProductsDisplayEvent(CartProductDisplayEvent event,
      Emitter<CartProductDisplayState> emit) async{
    emit(state.copyWith(appStatus: AppStatus.loading));
    var returnData=await s1<GetCartProductsUsecase>().call();
    returnData.fold((error){
      emit(state.copyWith(appStatus:AppStatus.fail));
    }, (data){
      emit (state.copyWith(appStatus: AppStatus.success,productOrderedEntity: data));
    });


  }

  FutureOr<void> _cartProductRemoveEvent(
      CartProductRemoveEvent event, Emitter<CartProductDisplayState> emit)async {
    var returnData=await s1<RemoveCartProductsUsecase>().call(params:event.productId );

    returnData.fold((error){
      emit(state.copyWith(appStatus: AppStatus.fail));
    }, (data){
      final updatedList=List<ProductOrderedEntity>.
      from(state.productsOrderedEntity)..removeWhere((product)=>product.productId==event.productId);
emit(state.copyWith(appStatus: AppStatus.success,
      productOrderedEntity: updatedList));
    });

  }
}
