import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/presentation/pages/forgot_password.dart';

import '../../common/bloc/button_bloc/button_bloc.dart';
import '../../common/bloc/button_bloc/button_event.dart';
import '../../common/bloc/button_bloc/button_state.dart';
import '../../common/widget/reactive_button.dart';
import '../../data/auth/model/user_signin_req.dart';
import 'Home/home/home_page.dart';

class EnteredPassword extends StatefulWidget {
  final UserSigninReq signinReq;

  const EnteredPassword({super.key, required this.signinReq});

  @override
  State<EnteredPassword> createState() => _EnteredPasswordState();
}

class _EnteredPasswordState extends State<EnteredPassword> {
  final TextEditingController passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ButtonBloc(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<ButtonBloc, ButtonState>(
          listener: (context, state) {
            if (state.status == ButtonStatus.loading) {}

            if (state.status == ButtonStatus.fail) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }

            if (state.status == ButtonStatus.success &&
                state.message == "Login Successfully") {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));

              AppNavigator.pushAndRemove(context, HomePage());
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: BlocBuilder<ButtonBloc, ButtonState>(
              builder: (context, state) {
                return Column(
                  children: [
                    TextField(
                      controller: passwordController,
                      decoration: InputDecoration(hintText: "Password"),
                    ),

                    const SizedBox(height: 20),

                    BasicReactiveButton(
                      title: "Login",
                      onPressed: () {
                        final user = UserSigninReq(
                          emailAddress: widget.signinReq.emailAddress,
                          password: passwordController.text,
                        );

                        context.read<ButtonBloc>().add(LoginEvent(user));
                      },
                    ),
                    SizedBox(height: 20),
                    _accountText(context),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _accountText(BuildContext context) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(
            text: " Forgot Password ?",
            style: TextStyle(fontWeight: FontWeight.bold),
            recognizer: TapGestureRecognizer()
              ..onTap = () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) {
                      return ForgotPassword();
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
