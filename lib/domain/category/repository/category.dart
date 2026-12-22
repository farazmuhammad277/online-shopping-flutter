import 'package:dartz/dartz.dart';

import '../enitity/category.dart';

abstract class CategoryRepository {
  Future<Either<String, List<CategoryEntity>>> getCategories();
  Future<void> addCategory(CategoryEntity category); // Add this line
}
