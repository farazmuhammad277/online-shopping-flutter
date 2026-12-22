import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_bloc.dart';
import 'package:online_shopping/presentation/bloc/product_size_selection/product_size_event.dart';

import '../../../bloc/product_size_selection/product_size_state.dart';

class ProductLoadSizes extends StatelessWidget {
  final ProductEntity productEntity;

  const ProductLoadSizes({super.key, required this.productEntity});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSizeBloc, ProductSizeState>(
      builder: (context, state) {
        return Padding(
          padding: const EdgeInsets.all(4.0),
          child: Container(
            width: MediaQuery.of(context).size.width/1,
            height: MediaQuery.of(context).size.height/2,
            decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20),
              )
            ),
            child: Padding(
              padding: const EdgeInsets.all(8.0),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text("Select Size",
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),),
                  SizedBox(height: 20,),
                  Expanded(child: ListView.separated(itemBuilder: (context,index){
                    final sizeItem = productEntity.sizes[index];
                    final isSelected = state.selectSizes == sizeItem;
                    return GestureDetector(
                      onTap: (){
                        context.read<ProductSizeBloc>().add(SelectProductSizeEvent(sizeItem));
                        Navigator.pop(context);
                      },

                      child: Container(
                        height: 60,
                        decoration: BoxDecoration(
                          color: isSelected? AppColors.primary:AppColors.secondBackground,
                          borderRadius: BorderRadius.circular(100)
                        ),
                        child: Padding(
                          padding: const EdgeInsets.all(18.0),
                          child: Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              Text(sizeItem,style: TextStyle(fontWeight: FontWeight.bold,fontSize: 15),),
                              if(isSelected)
                                const Icon(Icons.check,
                                  color: Colors.white,
                                  size: 30,)
                            ],
                          ),
                        )

                          ),
                    );

                  }, separatorBuilder: (context,index){
                    return SizedBox(height: 20,);
                  }, itemCount: productEntity.sizes.length))


                ],
              ),
            ),


          ),
        );
      },
    );
  }
}
