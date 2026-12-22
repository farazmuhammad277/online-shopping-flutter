import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/widget/button.dart';
import 'package:online_shopping/core/configs/assets/app_images.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/presentation/pages/Home/home/home_page.dart';

class OrderPlacedPage extends StatelessWidget {
  const OrderPlacedPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.primary,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Center(
              child: Image.asset(AppImages.orderPlaced),
            ),
          ),
          SizedBox(height: 60,),
          Align(alignment: Alignment.bottomCenter,
          child: Container(
            height: 300,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.secondBackground,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(20),
                topRight: Radius.circular(20)
              )
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Order Placed Successfully",style:
                  TextStyle(fontSize: 20,
                  fontWeight: FontWeight.bold),)
                ,SizedBox(height: 20,),
                BasicAppButton(onPressed: (){
                  AppNavigator.pushAndRemove(context, HomePage());
                },title: "Finish",)
              ],
            ),
          ),)
        ],
      ),
    );
  }
}
