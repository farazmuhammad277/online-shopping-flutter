import 'dart:io';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/presentation/pages/Home/Widgets/UploadImage.dart';

import '../Widgets/categories_page.dart';
import '../Widgets/header.dart';
import '../Widgets/new_in.dart';
import '../Widgets/search_field.dart';
import '../Widgets/top_selling.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  File? selectedImage;

  @override
  void initState() {
    super.initState();
    // 🚀 UNCOMMENT the line below and run Hot Restart once to upload all items!
    seedProductsShortcut();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CustomScrollView(

        slivers: [

          SliverAppBar(
            surfaceTintColor: Colors.transparent, // 🛑 Prevents color tint change on scroll
            backgroundColor: Theme.of(context).scaffoldBackgroundColor,            elevation: 0,
            automaticallyImplyLeading: true,
            toolbarHeight: 150,
            pinned: true,
            title: Column(
              children: [
                const SizedBox(height: 10),
                Header(),
                const SizedBox(height: 14),
                const SearchField(),
                const SizedBox(height: 34),

              ],
            ),

          ),
          SliverToBoxAdapter(
            child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  GestureDetector(
                    child:  Icon(
                      Icons.window,
                      size: 28,
                      fontWeight: FontWeight.bold, // Optional: adjust size as needed
                    ),
                    onTap: (){
                      AppNavigator.push(context,UploadImage());},),
                  SizedBox(height: 14),
                  CategoriesPage(),
                   SizedBox(height: 14,),
                   TopSelling(),
                  NewIn(),

                ]),

          )
        ],

      ),
    );
  }
}

/// A batch script containing diverse products (Bags, Watches, Shirts)
/// structured to flawlessly match your database requirements.
Future<void> seedProductsShortcut() async {
  final FirebaseFirestore firestore = FirebaseFirestore.instance;
  final WriteBatch batch = firestore.batch();

  List<Map<String, dynamic>> mockProducts = [
    // 💼 CATEGORY: BAGS
    {
      "categoryId": "bags_cat",
      "productId": "bag_01",
      "title": "Classic Leather ",
      "price": 79.99,
      "discountedPrice": 65.0,
      "salesNumber": 34,
      "gender": 0,
      "createdDate": Timestamp.now(),
      "images": ["https://images.pexels.com/photos/2905238/pexels-photo-2905238.jpeg"],
      "sizes": ["Standard"],
      "colors": [
        {"title": "Tan Brown", "hexCode": "A0522D"},
        {"title": "Black", "hexCode": "000000"}
      ]
    },
    // ⌚ CATEGORY: WATCHES
    {
      "categoryId": "watches_cat",
      "productId": "watch_02",
      "title": "Black Chronograph Elite",
      "price": 149.99,
      "discountedPrice": 120.0,
      "salesNumber": 45,
      "gender": 0,
      "createdDate": Timestamp.now(),
      "images": ["https://images.pexels.com/photos/277390/pexels-photo-277390.jpeg"],
      "sizes": ["40", "42"],
      "colors": [
        {"title": "Silver Accent", "hexCode": "C0C0C0"},
        {"title": "Matte Black", "hexCode": "1A1A1A"}
      ]
    },
    // 👕 CATEGORY: SHIRTS
    {
      "categoryId": "Ladies Shoes",
      "productId": "shoes_03",
      "title": "Casual Denim Button-Up",
      "price": 45.00,
      "discountedPrice": 0.0,
      "salesNumber": 89,
      "gender": 0,
      "createdDate": Timestamp.now(),
      "images": ["https://firebasestorage.googleapis.com/v0/b/online-shopping-e5f2c.firebasestorage.app/o/Products%2FImages%2Fpexels-monicore-134064.jpg?alt=media&token=c5bc655c-55a0-4c6f-88d8-8e29d8198c1f"],
      "sizes": ["S", "M", "L", "XL"],
      "colors": [
        {"title": "Classic Blue", "hexCode": "4682B4"}
      ]
    },
    // 💼 CATEGORY: BAGS (Item 2)
    {
      "categoryId": "bags_cat",
      "productId": "bag_04",
      "title": "Minimalist Travel Duffel",
      "price": 110.00,
      "discountedPrice": 95.0,
      "salesNumber": 18,
      "gender": 0,
      "createdDate": Timestamp.now(),
      "images": ["https://images.pexels.com/photos/1031955/pexels-photo-1031955.jpeg"],
      "sizes": ["45L"],
      "colors": [
        {"title": "Charcoal", "hexCode": "36454F"}
      ]
    },
    // 👕 CATEGORY: SHIRTS (Item 2)
    {
      "categoryId": "shirts_cat",
      "productId": "shirt_05",
      "title": "Premium White Oxford Shirt",
      "price": 55.00,
      "discountedPrice": 45.0,
      "salesNumber": 112,
      "gender": 0,
      "createdDate": Timestamp.now(),
      "images": ["https://images.pexels.com/photos/1656684/pexels-photo-1656684.jpeg"],
      "sizes": ["M", "L", "XL"],
      "colors": [
        {"title": "Pure White", "hexCode": "FFFFFF"}
      ]
    }
  ];

  for (var product in mockProducts) {
    DocumentReference docRef = firestore.collection('Products').doc();
    batch.set(docRef, product);
  }

  await batch.commit();
  print("🚀 Diverse items (Bags, Watches, Shirts) uploaded successfully!");
}