import 'package:online_shopping/core/usecase/usecase.dart';

import '../../../service_locator.dart';
import '../enitity/category.dart';
import '../repository/category.dart';

class AddCategoryUseCase extends UseCase<void, CategoryEntity> {
  @override
  Future<void> call({CategoryEntity? params}) {
    // We pass the entity to the repository to be saved
    return s1<CategoryRepository>().addCategory(params!);
  }
}
