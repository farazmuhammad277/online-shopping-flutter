import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:online_shopping/domain/product/usecase/add_or_remove_favourite_product.dart';
import 'package:online_shopping/domain/product/usecase/is_favourite.dart';

import '../../../service_locator.dart';
import 'favorite_icon_event.dart';
import 'favorite_icon_state.dart';

class FavoriteIconBloc extends Bloc<FavoriteIconEvent, FavoriteIconState> {
  FavoriteIconBloc() : super(const FavoriteIconState()) {
    on<CheckIsFavoriteEvent>(_onCheckIsFavoriteEvent);
    on<ToggleFavoriteIconEvent>(_onToggleFavoriteIconEvent);
  }

  // 1. IsFavouriteUseCase براہ راست bool ریٹرن کرتا ہے
  FutureOr<void> _onCheckIsFavoriteEvent(
      CheckIsFavoriteEvent event,
      Emitter<FavoriteIconState> emit,
      ) async {
    bool isFavorite = await s1<IsFavouriteUseCase>().call(params: event.productId);
    emit(state.copyWith(favoriteIcon: isFavorite));
  }

  // 2. AddOrRemoveFavouriteProductUseCase Either ریٹرن کرتا ہے
  FutureOr<void> _onToggleFavoriteIconEvent(
      ToggleFavoriteIconEvent event,
      Emitter<FavoriteIconState> emit,
      ) async {
    // کلک کرتے ہی UI کو فوری رسپانس دیں
    // final currentStatus = state.favoriteIcon;
    emit(state.copyWith(favoriteIcon: !state.favoriteIcon));

    var result = await s1<AddOrRemoveFavouriteProductUseCase>().call(
      params: event.product,
    );

    result.fold(
          (error) {
        emit(state.copyWith(favoriteIcon: state.favoriteIcon));
      },
          (data) {
          emit(state.copyWith(favoriteIcon: data));

      },
    );
  }
}