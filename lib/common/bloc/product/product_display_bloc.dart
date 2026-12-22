import 'package:bloc/bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_event.dart';
import 'package:online_shopping/common/bloc/product/product_display_state.dart';

import '../../../core/usecase/usecase.dart';

class ProductDisplayBloc extends Bloc<ProductDisplayEvent, ProductDisplayState> {
  final UseCase useCase;

  ProductDisplayBloc({required this.useCase}) : super(const ProductDisplayState()) {
    on<ProductDisplayEvent>(_productDisplayEvent);
  }

  Future<void> _productDisplayEvent(
      ProductDisplayEvent event,
      Emitter<ProductDisplayState> emit,
      ) async {
    emit(state.copyWith(status: AppStatus.loading));

    try {
      final result = await useCase.call(params: event.params);

      result.fold(
            (error) {
          emit(
            state.copyWith(
              status: AppStatus.failure,
              message: error.toString(),
            ),
          );
        },
            (data) {
          emit(
            state.copyWith(
              status: AppStatus.success,
              message: "Product Display Successfully",
              productDIsplayInfo: List.from(data), // ✅ FIX: Correct parameter name passing
            ),
          );
        },
      );
    } catch (e) {
      emit(
        state.copyWith(
          status: AppStatus.failure,
          message: e.toString(),
        ),
      );
    }
  }
}