class UserCreation {
  final String? firstName;
  final String? lastName;
  final String? emailAddress;
  final String? password;
  String? age;
  String? gender;

  UserCreation({
    required this.firstName,
    required this.lastName,
    required this.emailAddress,
    required this.password,
    this.gender,
    this.age,
  });

  UserCreation copyWith({String? gender, String? age}) {
    return UserCreation(
      firstName: firstName,
      lastName: lastName,
      emailAddress: emailAddress,
      password: password,
      gender: gender ?? this.gender,
      age: age ?? this.age,
    );
  }
}
