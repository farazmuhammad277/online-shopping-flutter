import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../repository/auth.dart';

class GetUserUseCase extends UseCase<Either, dynamic> {
  final AuthRepository repository;

  GetUserUseCase(this.repository);

  @override
  Future<Either> call({dynamic params}) {
    return repository.getUser();
  }
}
