import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_bloc.dart';
import 'package:online_shopping/common/bloc/product/product_display_event.dart';
import 'package:online_shopping/common/bloc/product/product_display_state.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/common/widget/product_card.dart';
import 'package:online_shopping/domain/category/enitity/category.dart';
import 'package:online_shopping/domain/product/entity/product_entity.dart';
import 'package:online_shopping/domain/product/usecase/get_prdouct_by_category_id.dart';

import '../../service_locator.dart';

class CategoryProducts extends StatelessWidget {
  final CategoryEntity categoryEntity;
  const CategoryProducts({super.key,
  required this.categoryEntity});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(),
      body: BlocProvider(create: (context)=>ProductDisplayBloc(
        useCase: s1<GetProductByCategoryIdUseCase>(),)..add(ProductDisplayEvent(params: categoryEntity.categoryId)),
      child: BlocBuilder<ProductDisplayBloc,ProductDisplayState>(builder: (context,state){
        if(state.status==AppStatus.loading){
          return Center(child: CircularProgressIndicator(),);


        }
        if(state.status==AppStatus.success){
          final List<ProductEntity> products = state.productDIsplayInfo ?? [];
          return Padding(
            padding: const EdgeInsets.all(10.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _categoryInfo(categoryEntity,products),

                SizedBox(height: 10,),
                _products(products),

              ],
            ),
          );
        }
        if(state.status==AppStatus.failure){
          return Center(child: Text(state.message),);


        }
        return Container();
      }
      ),
      ),


    );
  }
}
Widget _categoryInfo(CategoryEntity category,List<ProductEntity> products){
  return Text("${category.title}(${products.length})",style: TextStyle(fontWeight: FontWeight.bold,fontSize: 16),);
}

Widget _products(List<ProductEntity> products){
return Expanded(child: GridView.builder(
  itemCount: products.length,
    gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 2,
    crossAxisSpacing: 10,
    mainAxisSpacing: 10,
    childAspectRatio: 0.6)
    , itemBuilder: (BuildContext context,int index){
    return ProductCard(productEntity: products[index],);

}));
}
