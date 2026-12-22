import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';

import '../my_favorite.dart';

class MyFavoriteTile extends StatelessWidget {
  const MyFavoriteTile({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(context, MyFavoritePage());
      },
      child: Padding(
        padding: const EdgeInsets.all(12.0),
        child: Container(
          height: 70,
          decoration: BoxDecoration(
            color: AppColors.secondBackground,
            borderRadius: BorderRadius.circular(15),
          ),
          child: const Padding(
            padding: EdgeInsets.symmetric(horizontal: 18.0),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [Text("My Favorites"), Icon(Icons.arrow_forward_ios)],
            ),
          ),
        ),
      ),
    );
  }
}
