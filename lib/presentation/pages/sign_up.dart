import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/widget/button.dart';
import 'package:online_shopping/data/auth/model/user_cre_req.dart';
import 'package:online_shopping/presentation/pages/gender_and_age.dart';
import 'package:online_shopping/presentation/pages/signin.dart';

class SignUp extends StatefulWidget {
  SignUp({super.key});

  @override
  State<SignUp> createState() => _SignUpState();
}

class _SignUpState extends State<SignUp> {
  final firstNameController = TextEditingController();

  final lastNameController = TextEditingController();

  final emailController = TextEditingController();

  final passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("Register")),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: SingleChildScrollView(
          child: Column(
            children: [
              SizedBox(height: 30),
              _field(firstNameController, "First Name"),
              SizedBox(height: 20),
              _field(lastNameController, "Last Name"),
              SizedBox(height: 20),
              _field(emailController, "Email"),
              SizedBox(height: 20),
              _field(passwordController, "Password"),
              SizedBox(height: 40),

              BasicAppButton(
                color: Colors.purple,
                title: "Next",
                onPressed: () {
                  final user = UserCreation(
                    firstName: firstNameController.text,
                    lastName: lastNameController.text,
                    emailAddress: emailController.text,
                    password: passwordController.text,
                  );

                  AppNavigator.push(context, GenderAndAge(userCreation: user));
                },
              ),

              SizedBox(height: 20),

              RichText(
                text: TextSpan(
                  children: [
                    TextSpan(text: "Already have account? "),
                    TextSpan(
                      text: "Login",
                      style: TextStyle(fontWeight: FontWeight.bold),
                      recognizer: TapGestureRecognizer()
                        ..onTap = () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(builder: (_) => SignInPage()),
                          );
                        },
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _field(TextEditingController c, String hint) {
    return TextField(
      controller: c,
      decoration: InputDecoration(hintText: hint, border: OutlineInputBorder()),
    );
  }
}
