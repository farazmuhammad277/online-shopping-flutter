import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../repository/auth.dart';

class GetAgesUseCase extends UseCase<Either<String, List<String>>, dynamic> {
  final AuthRepository repository;

  GetAgesUseCase(this.repository);

  @override
  Future<Either<String, List<String>>> call({dynamic params}) {
    return repository.getAges();
  }
}
