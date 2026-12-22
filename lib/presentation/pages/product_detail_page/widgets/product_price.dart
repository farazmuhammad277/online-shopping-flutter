import 'package:flutter/material.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

import '../../../../common/helper/product/product_price.dart';

class ProductPrice extends StatelessWidget {
  final ProductEntity productEntity;
  const ProductPrice({super.key,required this.productEntity});

  @override
  Widget build(BuildContext context) {
    double currentPrice = ProductPriceHelper.provideCurrentPrice(productEntity);
    return Text("\$$currentPrice"
        // " "+"${productEntity.discountedPrice!=0 ?
    // productEntity.discountedPrice.toString():productEntity.price.toString()}",
   , style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold,color: Colors.blue));
  }
}
