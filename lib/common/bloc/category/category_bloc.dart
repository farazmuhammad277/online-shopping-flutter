import 'dart:async';

import 'package:bloc/bloc.dart';

import '../../../domain/category/usecases/categories.dart';
import '../../../service_locator.dart';
import 'category_event.dart';
import 'category_state.dart';

class CategoryBloc extends Bloc<CategoryEvent, CategoryState> {
  CategoryBloc() : super(CategoryState()) {
    on<CategoryFetchEvent>(categoryFetchEvent);
  }

  FutureOr<void> categoryFetchEvent(
    CategoryFetchEvent event,
    Emitter<CategoryState> emit,
  ) async {
    emit(state.copyWith(status: AppStatus.loading));

    var returnedCategory = await s1<CategoryUseCases>().call();

    returnedCategory.fold(
      (error) {
        emit(
          state.copyWith(status: AppStatus.failure, message: error.toString()),
        );
      },
      (data) {
        emit(
          state.copyWith(
            categoryInfo: data,
            message: "Category Loaded Successfully",
            status: AppStatus.success,
          ),
        );
      },
    );
  }
}
