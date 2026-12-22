

import 'package:flutter/material.dart';
import 'package:online_shopping/presentation/pages/settings/pages/widgets/product_order_card.dart';

import '../../../../common/widget/app_bar.dart';
import '../../../../domain/order/entities/product_ordered.dart';

class OrderItemsPages extends StatelessWidget {
  final List<ProductOrderedEntity> products;
  const OrderItemsPages({
    required this.products,
    super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: const BasicAppbar(
          title: Text(
              'Order Items'
          ),
        ),
        body: _products()
    );
  }

  Widget _products() {
    return ListView.separated(
        padding: const EdgeInsets.all(16),
        itemBuilder: (context, index) {
          return OrderItemCard(
            productOrderedEntity: products[index] ,
          );
        },
        separatorBuilder: (context, index) => const SizedBox(height: 10,),
        itemCount: products.length
    );
  }
}