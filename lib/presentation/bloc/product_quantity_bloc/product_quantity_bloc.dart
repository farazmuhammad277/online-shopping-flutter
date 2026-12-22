import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_event.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_state.dart';


class ProductQuantityBloc extends Bloc<ProductQuantityEvent, ProductQuantityState> {
  ProductQuantityBloc() : super(ProductQuantityState(quantity: 1)) {
    on<ProductIncrementQuantity>(_onIncrement);
    on<ProductDecrementQuantity>(_onDecrement);
  }


    void _onIncrement(ProductIncrementQuantity event,
        Emitter<ProductQuantityState> emit) {
      emit(state.copyWith(quantity: state.quantity + 1));
    }


  void _onDecrement(ProductDecrementQuantity event,
      Emitter<ProductQuantityState> emit) {
    if (state.quantity > 1) {
      emit(state.copyWith(quantity: state.quantity - 1));
    }
  }
}
