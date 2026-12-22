import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:dartz/dartz.dart';
import 'package:firebase_auth/firebase_auth.dart';

import '../model/user_cre_req.dart';
import '../model/user_signin_req.dart';

abstract class AuthFirebaseServices {
  Future<Either<String, void>> signup(UserCreation user);
  Future<Either<String, void>> signin(UserSigninReq user);
  Future<Either<String, List<String>>> getAges();
  Future<Either<String, void>> sendPasswordResetEmail(String email);
  Future<bool> isLoggedIn();
  Future<Either> getUser();
}

class AuthFirebaseServicesImpl extends AuthFirebaseServices {
  @override
  Future<Either<String, void>> signup(UserCreation user) async {
    try {
      var returnData = await FirebaseAuth.instance
          .createUserWithEmailAndPassword(
            email: user.emailAddress!,
            password: user.password!,
          );
      await FirebaseFirestore.instance
          .collection("Users")
          .doc(returnData.user!.uid)
          .set({
            "firstName": user.firstName,
            "lastName": user.lastName,
            "email": user.emailAddress,
            "password": user.password,
            "gender": user.gender,
            "age": user.age,
          });
      return Right(null);
    } on FirebaseAuthException catch (e) {
      String message = e.message ?? "Signup failed";
      if (e.code == "weak-password") {
        message = "password is too weak";
      } else if (e.code == "email-already-in-use") {
        message = "account with this email already exist";
      }
      return Left(message);
    }
  }

  @override
  Future<Either<String, List<String>>> getAges() async {
    try {
      var returnedData = await FirebaseFirestore.instance
          .collection("Ages")
          .get();
      List<String> ages = returnedData.docs
          .map((doc) => doc['value'].toString())
          .toList();
      return Right(ages);
    } catch (e) {
      return Left("Please Try Again");
    }
  }

  @override
  Future<Either<String, void>> signin(UserSigninReq user) async {
    try {
      await FirebaseAuth.instance.signInWithEmailAndPassword(
        email: user.emailAddress,
        password: user.password!,
      );

      return const Right(null);
    } on FirebaseAuthException catch (e) {
      String message = e.message ?? "Login failed, Try Again ";
      if (e.code == "Invalid-email") {
        message = "User With This Email Does Not Exist";
      } else if (e.code == "Invalid-Credentials") {
        message = "Password does not match";
      }
      return Left(message);
    } catch (e) {
      return Left(e.toString());
    }
  }

  @override
  Future<Either<String, void>> sendPasswordResetEmail(String email) async {
    try {
      await FirebaseAuth.instance.sendPasswordResetEmail(email: email);
      return const Right(null);
    } on FirebaseAuthException catch (e) {
      return Left(e.message ?? "Please Try Again");
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    final user = FirebaseAuth.instance.currentUser;
    if (user == null) return false;

    try {
      await user.reload();
      return true;
    } catch (e) {
      await FirebaseAuth.instance.signOut();
      return false;
    }
  }

  @override
  Future<Either<String, Map<String, dynamic>>> getUser() async {
    try {
      final currentUser = FirebaseAuth.instance.currentUser;

      if (currentUser == null) {
        return Left("User login nahi hai");
      }
      var doc = await FirebaseFirestore.instance
          .collection("Users")
          .doc(currentUser.uid)
          .get();
      final data = doc.data();
      if (data == null) {
        return Left("User data nahi mila");
      }

      return Right(data);
    } catch (e) {
      return Left("Please Try Again");
    }
  }
}
