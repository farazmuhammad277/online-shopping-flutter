import 'package:dartz/dartz.dart';
import 'package:online_shopping/data/auth/model/user.dart';
import 'package:online_shopping/data/auth/model/user_signin_req.dart';

import '../../../domain/auth/repository/auth.dart';
import '../../../service_locator.dart';
import '../data_source/auth_firebase_services.dart';
import '../model/user_cre_req.dart';

class AuthRepoImpl extends AuthRepository {
  final AuthFirebaseServices remote;

  AuthRepoImpl({required this.remote});

  @override
  Future<Either<String, void>> signup(UserCreation user) {
    return remote.signup(user);
  }

  @override
  Future<Either<String, List<String>>> getAges() {
    return remote.getAges();
  }

  @override
  Future<Either<String, void>> signin(UserSigninReq user) {
    return remote.signin(user);
  }

  @override
  Future<Either<String, void>> sendPasswordResetEmail(String email) {
    return remote.sendPasswordResetEmail(email);
  }

  @override
  Future<bool> isLoggedIn() {
    return remote.isLoggedIn();
  }

  @override
  Future<Either> getUser() async {
    var user = await s1<AuthFirebaseServices>().getUser();
    return user.fold(
      (error) => Left(error),
      (data) => Right(UserModel.fromJson(data).toEntity()),
    );
  }
}
