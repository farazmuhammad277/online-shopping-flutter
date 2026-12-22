import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:online_shopping/domain/order/usecases/get_orders_usecase.dart';
import 'package:online_shopping/presentation/bloc/order_display_bloc/order_display_event.dart';

import '../../../service_locator.dart';
import 'order_display_state.dart';


class OrderDisplayBloc extends Bloc<OrderEvent, OrderDisplayState> {
  OrderDisplayBloc()
      : super(OrderDisplayState(productOrder: [], status: AppStatus.initial)) {
    on<OrderProductDisplayEvent>(_orderProductDisplayEvent);
  }


  FutureOr<void> _orderProductDisplayEvent(OrderProductDisplayEvent event,
      Emitter<OrderDisplayState> emit) async {
    emit(state.copyWith(status: AppStatus.loading));
    var returnData = await s1<GetOrdersUseCase>().call();
    returnData.fold((error) {
      emit(state.copyWith(status: AppStatus.fail));
    }, (data) {
      emit(state.copyWith(status: AppStatus.success, productOrder: data));
    });
  }
}