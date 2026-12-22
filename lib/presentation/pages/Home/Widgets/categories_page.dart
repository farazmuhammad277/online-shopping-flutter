import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/category/category_event.dart';
import 'package:online_shopping/presentation/pages/Home/Widgets/UploadImage.dart';
import 'package:online_shopping/presentation/pages/Home/Widgets/all_categories_page.dart';

import '../../../../common/bloc/category/category_bloc.dart';
import '../../../../common/bloc/category/category_state.dart';
import '../../../../common/helper/navigator/app_navigator.dart';
import '../../../../domain/category/enitity/category.dart';

class CategoriesPage extends StatefulWidget {
  const CategoriesPage({super.key});

  @override
  State<CategoriesPage> createState() => _CategoriesPageState();
}

class _CategoriesPageState extends State<CategoriesPage> {
  final List<CategoryEntity> categories = []; // dummy or API data

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => CategoryBloc()..add(CategoryFetchEvent()),
      child: BlocBuilder<CategoryBloc, CategoryState>(
        builder: (context, state) {
          if (state.status == AppStatus.loading) {
            return Center(child: CircularProgressIndicator());
          }
          if (state.status == AppStatus.success) {
            return Column(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [


                _seaALL(context),
                SizedBox(height: 20),

                SizedBox(height: 110, child: _categories(state.categoryInfo))
              ],
            );
          }
          return SizedBox();
        },
      ),
    );
  }
}

Widget _seaALL(BuildContext context) {
  return Row(
    mainAxisAlignment: MainAxisAlignment.spaceBetween,
    children: [


       Text(
        'Categories',
        style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
      ),
      GestureDetector(
        onTap: () {
          AppNavigator.push(context, const AllCategoriesPage());
        },
        child: const Text(
          'See All',
          style: TextStyle(fontWeight: FontWeight.w400, fontSize: 16),
        ),
      ),
    ],
  );
}

Widget _categories(List<CategoryEntity> categories) {
  return ListView.separated(
    scrollDirection: Axis.horizontal,
    shrinkWrap: true,

    itemBuilder: (context, index) {
      return Column(
        children: [
          Container(
            height: 60,
            width: 60,
            decoration: BoxDecoration(
              image: DecorationImage(
                fit: BoxFit.fill,
                image: NetworkImage(categories[index].image),
              ),
              shape: BoxShape.circle,
              color: Colors.white,
            ),
          ),

          SizedBox(height: 10),

          Text(
            categories[index].title,
            style: const TextStyle(fontWeight: FontWeight.w400, fontSize: 14),
          ),
        ],
      );
    },

    separatorBuilder: (context, index) => SizedBox(width: 20),

    itemCount: categories.length,
  );
}
