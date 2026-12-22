import 'package:flutter/material.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';

class ProductTitle extends StatelessWidget {
  final ProductEntity productEntity;
  const ProductTitle({super.key,required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return Text(productEntity.title,
    style: TextStyle(fontSize: 18,fontWeight: FontWeight.bold),);
  }
}
