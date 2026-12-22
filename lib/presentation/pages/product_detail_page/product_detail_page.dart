import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_bloc.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/presentation/bloc/favorite_icon_bloc/favorite_icon_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_color_selection_bloc/product_color_selection_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_bloc.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/add_to_bag.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/favourite_button.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_colors.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_images.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_price.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_quantity.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_title.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/selected_color.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/selected_sizes.dart';

import '../../../domain/product/entity/product_entity.dart';
import '../../bloc/favorite_icon_bloc/favorite_icon_event.dart';

class ProductDetailPage extends StatelessWidget {
  final ProductEntity productEntity;

  const ProductDetailPage({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
       providers: [
        BlocProvider(create:(context) => ProductQuantityBloc(),),
         BlocProvider(create:(context) => ProductColorSelectionBloc(),),
         BlocProvider(create:(context) => ProductSizeBloc(),),
         BlocProvider(create:(context) => ButtonBloc(),),
          BlocProvider(create:(context) => FavoriteIconBloc()..add(CheckIsFavoriteEvent(productId: productEntity.productId)),),
    ],
      child: Builder(
        builder: (context) {
          return Scaffold(
              appBar: BasicAppbar(hideBack: false,action: FavouriteButton(product: productEntity,),),
              body: SingleChildScrollView(

                child: Padding(
                  padding: const EdgeInsets.all(10.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      ProductImages(productEntity: productEntity),
                      SizedBox(height: 10,),
                      ProductTitle(productEntity: productEntity),
                      SizedBox(height: 10,),
                      ProductPrice(productEntity: productEntity),
                      SizedBox(height: 15,),
                      SelectedSizes(productEntity: productEntity,),
                      SizedBox(height: 10,),
                      SelectedColor(productEntity: productEntity),
                      SizedBox(height: 10,),
                      ProductQuantity(productEntity: productEntity),
                      SizedBox(height: 40,),

                      AddToBag(productEntity: productEntity,)


                    ],
                  ),
                ),
              )


          );
        }
      ),
    );
  }
}
