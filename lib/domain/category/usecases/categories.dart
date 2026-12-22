import 'package:dartz/dartz.dart';
import 'package:online_shopping/core/usecase/usecase.dart';

import '../../../service_locator.dart';
import '../enitity/category.dart';
import '../repository/category.dart';

class CategoryUseCases
    extends UseCase<Either<String, List<CategoryEntity>>, dynamic> {
  // final CategoryRepository categoryRepository;
  // CategoryUseCases(this.categoryRepository);

  @override
  Future<Either<String, List<CategoryEntity>>> call({params}) {
    return s1<CategoryRepository>().getCategories();
  }
}
