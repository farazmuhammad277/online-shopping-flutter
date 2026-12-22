import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_event.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_state.dart';


class ProductSizeBloc extends Bloc<ProductSizeEvent, ProductSizeState> {
  ProductSizeBloc() : super(ProductSizeState(loadSizes: [])) {
    on<LoadProductSizeEvent>(_loadProductSizeEvent);
    on<SelectProductSizeEvent>(_selectProductSizeEvent);

  }
  void _loadProductSizeEvent(LoadProductSizeEvent event,Emitter<ProductSizeState> emit){
    emit(state.copyWith(loadSizes: event.loadSize));
  }

  void _selectProductSizeEvent(SelectProductSizeEvent event,Emitter<ProductSizeState> emit){
    emit(state.copyWith(selectSizes: event.selectSize));
  }
}
