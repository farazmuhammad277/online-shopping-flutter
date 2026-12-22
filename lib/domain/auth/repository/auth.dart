import 'package:dartz/dartz.dart';

import '../../../data/auth/model/user_cre_req.dart';
import '../../../data/auth/model/user_signin_req.dart';

abstract class AuthRepository {
  Future<Either<String, void>> signup(UserCreation user);
  Future<Either<String, void>> signin(UserSigninReq user);
  Future<Either<String, List<String>>> getAges();
  Future<Either<String, void>> sendPasswordResetEmail(String email);
  Future<bool> isLoggedIn();
  Future<Either> getUser();
}
