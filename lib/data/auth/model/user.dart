

import 'package:json_annotation/json_annotation.dart';

import '../../../domain/auth/entity/user.dart';

part 'user.g.dart';

@JsonSerializable()
class UserModel {
  final String? userId;
  final String? gender;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? image;

  UserModel({
    this.userId,
    this.gender,
    this.firstName,
    this.lastName,
    this.email,
    this.image,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);

  Map<String, dynamic> toJson() => _$UserModelToJson(this);
}

extension UserXModel on UserModel {
  UserEntity toEntity() {
    return UserEntity(
      userId: userId ?? "",
      gender: gender ?? "",
      firstName: firstName ?? "",
      lastName: lastName ?? "",
      email: email ?? "",
      image: image ?? "",
    );
  }
}
