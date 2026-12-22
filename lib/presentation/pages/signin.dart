import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/common/widget/button.dart';
import 'package:online_shopping/data/auth/model/user_signin_req.dart';
import 'package:online_shopping/presentation/pages/entered_password.dart';
import 'package:online_shopping/presentation/pages/sign_up.dart';

class SignInPage extends StatefulWidget {
  SignInPage({super.key});

  @override
  State<SignInPage> createState() => _SignInPageState();
}

class _SignInPageState extends State<SignInPage> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(hideBack: true),
      body: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 55),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _signTxt(context),
            SizedBox(height: 20),
            _emailField(context),
            SizedBox(height: 20),

            _LoginButton(context),
            SizedBox(height: 20),

            _accountText(context),
          ],
        ),
      ),
    );
  }

  Widget _signTxt(BuildContext context) {
    return Text(
      "Sign in",
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _emailField(BuildContext context) {
    return TextField(
      controller: emailController,
      decoration: InputDecoration(
        hintText: "Enter Your Email",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _LoginButton(BuildContext context) {
    return BasicAppButton(
      onPressed: () {
        AppNavigator.push(
          context,
          EnteredPassword(
            signinReq: UserSigninReq(emailAddress: emailController.text),
          ),
        );
      },
      title: "Continue",
    );
  }

  Widget _accountText(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: "Dont have an account? "),
          TextSpan(
            text: " Create one",
            style: TextStyle(fontWeight: FontWeight.bold),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return SignUp();
                    },
                  ),
                );
              },
          ),
        ],
      ),
    );
  }
}
