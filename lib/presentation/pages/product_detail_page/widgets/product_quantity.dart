import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_quantity_bloc/product_quantity_event.dart';

import '../../../../core/configs/themes/app_colors.dart';
import '../../../../domain/product/entity/product_entity.dart';
import '../../../bloc/product_quantity_bloc/product_quantity_bloc.dart';
import '../../../bloc/product_quantity_bloc/product_quantity_state.dart';

class ProductQuantity extends StatelessWidget {
  final ProductEntity productEntity;

  const ProductQuantity({
    required this.productEntity,
    super.key
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductQuantityBloc, ProductQuantityState>(
      builder: (context, state) {
        return Container(
          height: 60,
          padding: const EdgeInsets.only(left: 12),
          decoration: BoxDecoration(
            color: AppColors.secondBackground,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              const Text(
                'Quantity',
                style: TextStyle(
                    fontWeight: FontWeight.w500,
                    fontSize: 14
                ),
              ),
              Row(
                children: [
                  IconButton(
                      onPressed: () {
                        context.read<ProductQuantityBloc>().add(ProductDecrementQuantity());
                      },
                      icon: Container(
                        height: 40,
                        width: 40,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.remove,
                            size: 30,
                          ),
                        ),
                      )
                  ),


                  const SizedBox(width: 10,),
                  Text(state.quantity.toString(),

                    style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 18
                    ),
                  ),

                  const SizedBox(width: 10,),
                  IconButton(
                      onPressed: () {
                        context.read<ProductQuantityBloc>().add(ProductIncrementQuantity());

                      },
                      icon: Container(
                        height: 40,
                        width: 40,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.primary
                        ),
                        child: const Center(
                          child: Icon(
                            Icons.add,
                            size: 30,
                          ),
                        ),
                      )
                  ),

                ],
              )
            ],
          ),
        );
      },
    );
  }
}