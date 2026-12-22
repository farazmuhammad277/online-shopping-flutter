import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:online_shopping/data/product/model/product.dart';

import '../../../domain/product/entity/product_entity.dart';

abstract class ProductFirebaseServices {
  Future<Either> getTopSelling();
  Future<Either> getNewIn();
  Future<Either> getProductByCategoryId(String categoryId);
  Future<Either> getProductByTitle(String title);
  Future<bool> isFavourite(String productId);
  Future<Either> addOrRemoveFavouriteProduct(ProductEntity product);
  Future<Either> getFavouriteProducts();



}

class ProductFirebaseServicesImpl extends ProductFirebaseServices {
  @override
  Future<Either> getTopSelling() async {
    try {
      // 1. Fetch the data from your Firestore Products collection
      var data = await FirebaseFirestore.instance
          .collection("Products")
          .where("salesNumber", isGreaterThanOrEqualTo: 20)
          .get();
      return Right(data.docs.map((e) => e.data()).toList());
    } catch (e) {
      return Left("Failed to fetch top selling products: $e");
    }
  }

  @override
  Future<Either> getNewIn() async {
    try {
      // 1. Fetch the data from your Firestore Products collection
      var data = await FirebaseFirestore.instance
          .collection("Products")
          .where("createdDate", isGreaterThanOrEqualTo: Timestamp.fromDate(
        DateTime(2026,7,25)
      ))
          .get();
      return Right(data.docs.map((e) => e.data()).toList());
    } catch (e) {
      return Left("Failed to fetch top selling products: $e");
    }
  }



  @override
  Future<Either<dynamic, dynamic>> getProductByCategoryId(String categoryId)async {
    try{
      var data=await FirebaseFirestore.instance.collection("Products")
          .where("categoryId",isEqualTo: categoryId).get();
      return Right(data.docs.map((e)=>e.data()).toList());
    }catch(e){
      return Left("Please Try Again");
    }
  }

  @override
  Future<Either<dynamic, dynamic>> getProductByTitle(String title) async{
    try{
      var data=await FirebaseFirestore.instance.collection("Products").where("title",isGreaterThanOrEqualTo: title).get();
      return Right(data.docs.map((e)=>e.data()).toList());
    }catch(e){
      return Left("Please Try Again");
    }

  }

  @override
  Future<Either<dynamic, dynamic>> addOrRemoveFavouriteProduct(ProductEntity product) async{
    // try{

      try{
        var user= FirebaseAuth.instance.currentUser;
        if (user == null) return Left("User not logged in");
        var favoritesRef = FirebaseFirestore.instance
            .collection("Users")
            .doc(user.uid)
            .collection("Favorites");
        var query = await favoritesRef
            .where("productId", isEqualTo: product.productId)
            .get();
        if (query.docs.isNotEmpty) {
          // Agar pehle se hai -> Delete (Remove)
          await query.docs.first.reference.delete();
          return Right(false); // False means unfavorited
        } else {
          // Agar nahi hai -> Add
          final productMap = product.fromEntity().toJson(); // ✅ product.fromEntity() use karen
          await favoritesRef.add(productMap);
          return Right(true); // True means favorited
        }
      } catch(e){
        return Left("Failed, Try Again");
      }

  }

  @override
  Future<bool> isFavourite(String productId) async{

    try{
      var user = FirebaseAuth.instance.currentUser;
       if (user == null) return false;
      var products= await FirebaseFirestore.instance.collection("Users").
      doc(user.uid).collection("Favorites").where("productId", isEqualTo: productId).get();
      return products.docs.isNotEmpty;

    }catch(e){
      return false;

    }
  }

  @override
  Future<Either<dynamic, dynamic>> getFavouriteProducts() async{
    try{
      var user= FirebaseAuth.instance.currentUser;
      var returnData= await FirebaseFirestore.instance.collection("Users").doc(user!.uid)
          .collection("Favorites").get();
      return Right(returnData.docs.map((e)=>e.data()).toList());
          }
    catch(e){
      return Left("Please try again");

    }
  }
}
