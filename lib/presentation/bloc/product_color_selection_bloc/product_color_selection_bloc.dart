import 'package:bloc/bloc.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_event.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_state.dart';


class ProductColorSelectionBloc extends Bloc<ProductColorSelectionEvent, ProductColorSelectionState> {
  ProductColorSelectionBloc() : super(ProductColorSelectionState(colors: [])) {
    on<LoadProductColorsEvent>(_loadProductColors);
    on<SelectColorsEvent>(_selectColors);
  }
  void _loadProductColors(LoadProductColorsEvent event, Emitter<ProductColorSelectionState> emit){
    emit(state.copyWith(colors: event.colors)
    );
  }
  void _selectColors(SelectColorsEvent event, Emitter<ProductColorSelectionState> emit){
    emit(state.copyWith(selectColors:event.selectedColors));
  }
}
