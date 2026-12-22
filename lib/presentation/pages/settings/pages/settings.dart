import 'package:flutter/material.dart';
import 'package:online_shopping/presentation/pages/settings/pages/widgets/my_favorite_tile.dart';
import 'package:online_shopping/presentation/pages/settings/pages/widgets/my_orders_tile.dart';

class SettingPage extends StatelessWidget {
  const SettingPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(appBar: AppBar(title: Text("Setting"),),
    body: Column(
      children: [
        SizedBox(height: 20,),
        MyFavoriteTile(),
        MyOrdersTile()

      ],
    ),);
  }
}
