import 'package:dartz/dartz.dart';

import '../../../core/usecase/usecase.dart';
import '../../../data/auth/model/user_cre_req.dart';
import '../repository/auth.dart';

class SignupUsecase extends UseCase<Either<String, void>, UserCreation> {
  final AuthRepository repository;

  SignupUsecase(this.repository);

  @override
  Future<Either<String, void>> call({UserCreation? params}) async {
    if (params!.emailAddress!.isEmpty) {
      return Left("Email required");
    }

    if (params.password!.length < 6) {
      return Left("Password must be 6+ characters");
    }

    if (params.firstName!.isEmpty) {
      return Left("Please Enter First Name");
    }

    if (params.firstName!.isEmpty) {
      return Left("Please Enter Last Name");
    }

    return await repository.signup(params);
  }
}
