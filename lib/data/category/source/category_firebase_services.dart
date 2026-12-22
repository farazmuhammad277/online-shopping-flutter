import 'dart:developer';
import 'dart:io';

import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_storage/firebase_storage.dart';

import '../../../domain/category/enitity/category.dart';

abstract class CategoryFirebaseServices {
  Future<Either<String, List<CategoryEntity>>> getCategories();
  Future<String> uploadCategoryImage(File file);
  Future<void> addCategory(CategoryEntity category);
}

class CategoryFirebaseServicesImpl extends CategoryFirebaseServices {
  @override
  Future<Either<String, List<CategoryEntity>>> getCategories() async {
    try {
      var snapshot = await FirebaseFirestore.instance
          .collection("Categories")
          .get();

      // We use Future.wait because getDownloadURL is an async call
      // that needs to happen for every item in the list.
      final categories = await Future.wait(
        snapshot.docs.map((doc) async {
          String imagePath = doc['image'] ?? "";
          String finalUrl = imagePath;

          // If the stored string is just a filename and not a URL, fetch it from Storage
          if (imagePath.isNotEmpty && !imagePath.startsWith('http')) {
            try {
              finalUrl = await FirebaseStorage.instance
                  .ref('Categories/Images/$imagePath')
                  .getDownloadURL();
            } catch (e) {
              log("Could not find image $imagePath in Storage: $e");
            }
          }

          return CategoryEntity(
            title: doc['title'] ?? "",
            image: finalUrl, // Now contains a real https:// link
            categoryId: doc['categoryId'] ?? "",
          );
        }).toList(),
      );

      return Right(categories);
    } catch (e) {
      return Left("Category Fetching Failed: ${e.toString()}");
    }
  }

  @override
  Future<String> uploadCategoryImage(File file) async {
    try {
      final ref = FirebaseStorage.instance.ref().child(
        'Categories/Images/${DateTime.now().millisecondsSinceEpoch}.png',
      );
      await ref.putFile(file);
      return await ref.getDownloadURL();
    } catch (e) {
      return "";
    }
  }

  @override
  Future<void> addCategory(CategoryEntity category) async {
    try {
      await FirebaseFirestore.instance.collection("Categories").add({
        'title': category.title,
        'image': category.image,
        'categoryId': category.categoryId,
      });
    } catch (e) {
      throw Exception("Failed to add category: $e");
    }
  }
}
