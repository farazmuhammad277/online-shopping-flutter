import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/product/data_source/product_firebase_services.dart';
import '../../../domain/product/entity/product_entity.dart';
import 'package:online_shopping/domain/product/repository/product.dart';
import 'package:online_shopping/service_locator.dart';

import '../model/product.dart';

class ProductRepoImpl extends ProductRepository {
  @override
  Future<Either> getTopSelling() async {
    var productServices = await s1<ProductFirebaseServices>().getTopSelling();
    return productServices.fold(
          (error) => left(error),
          (data) {
        return Right(
          List.from(data)
              .map((e) => ProductModel.fromJson(e).toEntity())
              .toList(),
        );
      },
    );
  }

  @override
  Future<Either> getNewIn() async {
    var productServices = await s1<ProductFirebaseServices>().getNewIn();
    return productServices.fold(
          (error) => left(error),
          (data) {
        return Right(
          List.from(data)
              .map((e) => ProductModel.fromJson(e).toEntity())
              .toList(),
        );
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> getProductByCategoryId(String categoryId) async {
    try {
      var productCategoryById =
      await s1<ProductFirebaseServices>().getProductByCategoryId(categoryId);

      return productCategoryById.fold(
            (error) => left(error),
            (data) {
          final products = List.from(data)
              .map((e) => ProductModel.fromJson(e).toEntity())
              .toList();
          return right(products);
        },
      );
    } catch (e) {
      return left(e.toString());
    }
  }

  @override
  Future<Either<dynamic, dynamic>> getProductByTitle(String title) async {
    var getProductByTitle =
    await s1<ProductFirebaseServices>().getProductByTitle(title);
    return getProductByTitle.fold(
          (error) => left(error),
          (data) {
        final productsTitle = List.from(data)
            .map((e) => ProductModel.fromJson(e).toEntity())
            .toList();
        return right(productsTitle);
      },
    );
  }

  @override
  Future<Either<dynamic, dynamic>> addOrRemoveFavouriteProduct(
      ProductEntity product) async {
    try {
      var returnData = await s1<ProductFirebaseServices>()
          .addOrRemoveFavouriteProduct(product);

      return returnData.fold(
            (error) => left(error),
            (data) => Right(data), // Toggle favorite sirf true/false ya success message deta hai
      );
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<bool> isFavourite(String productId) async {
    return await s1<ProductFirebaseServices>().isFavourite(productId);
  }

  // ✅ YAHAN PROBLEM THI - Ab mapping add kar di hai:
  @override
  Future<Either<dynamic, dynamic>> getFavouriteProducts() async {
    try {
      var returnData =
      await s1<ProductFirebaseServices>().getFavouriteProducts();

      return returnData.fold(
            (error) => Left(error),
            (data) {
          final products = List.from(data)
              .map((e) => ProductModel.fromJson(e).toEntity())
              .toList();
          return Right(products);
        },
      );
    } catch (e) {
      return Left(e.toString());
    }
  }
}