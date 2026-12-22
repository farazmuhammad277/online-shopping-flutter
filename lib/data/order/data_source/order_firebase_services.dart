import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../models/add_to_cart_req.dart';
import '../models/order_registration_req.dart';

abstract class OrderFirebaseServices {
  Future<Either> addToCart(AddToCartReq addToCartReq);
  Future<Either> getCartProducts();
  Future<Either> removeCartProduct(String id);
  Future<Either> orderRegistration(OrderRegistrationReq order);
  Future<Either> getOrders();

}

class OrderFirebaseServicesImpl extends OrderFirebaseServices{
  @override
  Future<Either<dynamic, dynamic>> addToCart(AddToCartReq addToCartReq)async {
    try{
      var user=await FirebaseAuth.instance.currentUser;
     await FirebaseFirestore.instance.collection("Users").doc(user!.uid).collection("Cart").add(
        addToCartReq.toJson()
      );
      return Right("Add to Cart was Successfully");
    }catch(e){
      return Left("Failed, Try Again");
    }
  }

  @override
Future<Either<dynamic, dynamic>> getCartProducts() async {
try {
var user = FirebaseAuth.instance.currentUser;

// 1. Await and store the snapshot query result
var returnedData = await FirebaseFirestore.instance
.collection("Users")
.doc(user!.uid)
.collection("Cart")
.get();

// 2. Map the list of Firestore DocumentSnapshots to dynamic Map objects
List<Map<String, dynamic>> products = returnedData.docs.map((doc) {
var data = doc.data();
 data['id'] = doc.id; // Optional: include document ID if your model requires it
return data;
}).toList();

// 3. Return the List inside Right
return Right(products);
} catch (e) {
return Left("Failed, Try Again");
}}

  @override
  Future<Either> removeCartProduct(String id) async{
try{
  var user= FirebaseAuth.instance.currentUser;
  var querySnapshot=await FirebaseFirestore.instance.collection("Users").doc(user!.uid).collection("Cart").where("productId",isEqualTo: id).get();
  for (var doc in querySnapshot.docs) {
    await doc.reference.delete(); // 👈 ڈیلیٹ کرنے کے لیے یہ لازمی ہے
  }
  return Right("Product Removed Successfully");

}
  catch(e){
    return Left("Try Again ");

  } }

  @override
  Future<Either<dynamic, dynamic>> orderRegistration(OrderRegistrationReq order)async {

   try {
     var user = FirebaseAuth.instance.currentUser;
     await FirebaseFirestore.instance.collection("Users").
     doc(user!.uid).collection("Orders").add(order.toJson());

     for (var item in order.products) {
       var cartQuery = await FirebaseFirestore.instance
           .collection("Users")
           .doc(user.uid)
           .collection("Cart")
           .where("productId", isEqualTo: item.productId)
           .get();

       for (var doc in cartQuery.docs) {
         await doc.reference.delete();
       }
     }
     return Right("Order registered successfully");
   }
catch(e) {
     return Left("Please Try Again");
   }
  }

  @override
  Future<Either<dynamic, dynamic>> getOrders() async {
    try{
      var user= FirebaseAuth.instance.currentUser;
      var returnData= await FirebaseFirestore.instance.collection("Users").doc(user!.uid)
          .collection("Orders").get();
      return Right(returnData.docs.map((e)=>e.data()).toList());
    }
    catch(e){
      return Left("Please try again");

    }
  }  }

