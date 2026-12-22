import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/presentation/bloc/favorite_icon_bloc/favorite_icon_bloc.dart';
import 'package:online_shopping/presentation/bloc/favorite_icon_bloc/favorite_icon_bloc.dart';
import 'package:online_shopping/presentation/bloc/favorite_icon_bloc/favorite_icon_event.dart';

import '../../../../domain/product/entity/product_entity.dart';
import '../../../bloc/favorite_icon_bloc/favorite_icon_state.dart';

class FavouriteButton extends StatelessWidget {
  final ProductEntity product; // 1. Accept the product instance

  const FavouriteButton({
    super.key,
    required this.product, // 2. Require it in the constructor
  });
  @override
  Widget build(BuildContext context) {
    return IconButton(
        onPressed: () {
          context.read<FavoriteIconBloc>().add(
            ToggleFavoriteIconEvent(product: product),
          );
        }, icon: Container(
      height: 40,
      width: 40,
      decoration: BoxDecoration(
          color: AppColors.secondBackground,
          shape: BoxShape.circle
      ),
      child: BlocBuilder<FavoriteIconBloc, FavoriteIconState>(
        builder: (context, state) {
          return Icon(state.favoriteIcon?Icons.favorite:Icons.favorite_outline, size: 15, color: Colors.white,);
        },
      ),
    ));
  }
}
