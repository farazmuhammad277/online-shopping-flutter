import 'package:dartz/dartz.dart';

import '../../../domain/category/enitity/category.dart';
import '../../../domain/category/repository/category.dart';
import '../../../service_locator.dart';
import '../source/category_firebase_services.dart';

class CategoryRepoImpl extends CategoryRepository {
  @override
  Future<Either<String, List<CategoryEntity>>> getCategories() async {
    var categoryServices = await s1<CategoryFirebaseServices>().getCategories();
    return categoryServices.fold(
      (error) {
        return Left(error);
      },
      (data) {
        return Right(data);
      },
    );
  }

  @override
  Future<void> addCategory(CategoryEntity category) async {
    return await s1<CategoryFirebaseServices>().addCategory(category);
  }
}
