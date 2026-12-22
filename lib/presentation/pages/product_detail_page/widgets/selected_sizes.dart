import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/helper/bottom_sheet/app_bottomsheet.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/pages/product_detail_page/widgets/product_load_sizes.dart';

import '../../../bloc/product_size_selection/product_size_bloc.dart';
import '../../../bloc/product_size_selection/product_size_state.dart';

class SelectedSizes extends StatelessWidget {
  final ProductEntity productEntity;

  const SelectedSizes({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSizeBloc, ProductSizeState>(
      builder: (context, state) {
        return GestureDetector(
          onTap: (){
            AppBottomSheet.display(context, BlocProvider.value(
                value: BlocProvider.of<ProductSizeBloc>(context),
            child: ProductLoadSizes(productEntity: productEntity,),));
          },
          child: Container(
            height: 60,
            decoration: BoxDecoration(
                color: AppColors.secondBackground,
                borderRadius: BorderRadius.circular(100)
            ),
            child: Padding(
              padding: const EdgeInsets.all(14.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
          
                  Text("Size",
                    style: TextStyle(fontWeight: FontWeight.w500,
                        fontSize: 14),
                  ),
                  Row(
                    children: [
                      Text(state.selectSizes.toString(),
                        style: TextStyle(
                            fontSize: 18, fontWeight: FontWeight.bold),),
                      SizedBox(width: 15,),
                      const Icon(Icons.keyboard_arrow_down, size: 30,),
          
                    ],)
                ],
              ),
            ),
          ),
        );
      },
    );
  }
}
