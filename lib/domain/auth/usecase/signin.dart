import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/auth/model/user_signin_req.dart';

import '../../../core/usecase/usecase.dart';
import '../repository/auth.dart';

class SigninUsecase extends UseCase<Either<String, void>, UserSigninReq> {
  final AuthRepository repository;

  SigninUsecase(this.repository);

  @override
  Future<Either<String, void>> call({UserSigninReq? params}) async {
    if (params == null) {
      return Left("Invalid request");
    }

    if (params.emailAddress.isEmpty) {
      return Left("Email required");
    }

    if (params.password == null || params.password!.length < 6) {
      return Left("Password must be 6+ characters");
    }

    return await repository.signin(params);
  }
}
