import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/category/category_bloc.dart';
import 'package:online_shopping/common/bloc/category/category_event.dart';
import 'package:online_shopping/common/bloc/category/category_state.dart';
import 'package:online_shopping/common/helper/images/image_display.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/presentation/pages/Home/Widgets/categories_page.dart';
import 'package:online_shopping/presentation/pages/category_products.dart';

import '../../../../domain/category/enitity/category.dart';

class AllCategoriesPage extends StatelessWidget {
  const AllCategoriesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(hideBack: false,),
      body: BlocProvider(
        create: (context)=>CategoryBloc()..add(CategoryFetchEvent()),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _shopByCategories(),
              SizedBox(height: 16,),
              Expanded( child: _Categories())
            ],
          ),
        ),
      ),
    );
  }
}
Widget _shopByCategories(){
  return Text("Shop By Categories",style: TextStyle(
   fontWeight: FontWeight.bold,
   fontSize: 26
  ),);
}

Widget _Categories(){
  return
    BlocBuilder<CategoryBloc,CategoryState>(builder: ((context, state) {
      if(state.status==AppStatus.loading){
        return Center(child: CircularProgressIndicator());

      }
      if(state.status==AppStatus.success){
        return ListView.separated(itemBuilder: ((context, index) =>
            GestureDetector(
              onTap: (){
                AppNavigator.push(context, CategoryProducts(categoryEntity: state.categoryInfo[index], ));
              },
              child: Container(
                        height: 78,
                        decoration: BoxDecoration(color: AppColors.secondBackground,
                borderRadius: BorderRadius.circular(8)),
                        child:Row(
              children: [
                Container(height: 50,
                    width: 50,
                    decoration: BoxDecoration(color: Colors.white,
                      shape: BoxShape.circle,
                      image: DecorationImage(
                        fit: BoxFit.cover,
                        image: NetworkImage(state.categoryInfo[index].image),
                      ),)),
                SizedBox(width: 15,),
                Text(state.categoryInfo[index].title,style: TextStyle(
                    fontWeight: FontWeight.w400,

                    fontSize:16
                ))
              ],
                        ) ,

                      ),
            )),
            separatorBuilder: ((context, index) {
              return SizedBox(height: 10 ,);} ), itemCount: state.categoryInfo.length
        );
      }
      return Container();
    }
    ));}
