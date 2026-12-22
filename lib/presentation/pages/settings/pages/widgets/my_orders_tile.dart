import 'package:flutter/material.dart';
import 'package:online_shopping/presentation/pages/settings/pages/my_final_orders.dart';

import '../../../../../common/helper/navigator/app_navigator.dart';
import '../../../../../core/configs/themes/app_colors.dart';

class MyOrdersTile extends StatelessWidget {
  const MyOrdersTile({super.key});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () {
        AppNavigator.push(context, MyFinalOrders());
      },
      child: Padding(
        padding: const EdgeInsets.all(10.0),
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
              children: [Text("My Orders"), Icon(Icons.arrow_forward_ios)],
            ),
          ),
        ),
      ),
    );
  }
}
