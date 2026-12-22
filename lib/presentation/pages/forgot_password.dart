import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_bloc.dart';
import 'package:online_shopping/common/bloc/button_bloc/button_event.dart';
import 'package:online_shopping/common/widget/app_bar.dart';
import 'package:online_shopping/common/widget/reactive_button.dart';
import 'package:online_shopping/presentation/pages/Home/home/home_page.dart';

import '../../common/bloc/button_bloc/button_state.dart';

class ForgotPassword extends StatefulWidget {
  ForgotPassword({super.key});

  @override
  State<ForgotPassword> createState() => _ForgotPasswordState();
}

class _ForgotPasswordState extends State<ForgotPassword> {
  final TextEditingController emailController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: BasicAppbar(hideBack: false),
      body: BlocProvider(
        create: (_) => ButtonBloc(),
        child: BlocListener<ButtonBloc, ButtonState>(
          listener: (context, state) {
            if (state.status == ButtonStatus.loading) {}

            if (state.status == ButtonStatus.fail) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));
            }

            if (state.status == ButtonStatus.success) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(state.message)));

              Future.microtask(() {
                Navigator.pushAndRemoveUntil(
                  context,
                  MaterialPageRoute(builder: (_) => HomePage()),
                  (route) => false,
                );
              });
            }
          },
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 80),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _ForgotPasswordText(context),
                SizedBox(height: 20),
                _passwordField(context),
                SizedBox(height: 20),
                _LoginButton(),
                SizedBox(height: 20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _ForgotPasswordText(BuildContext context) {
    return Text(
      "Forgot Password",
      style: TextStyle(fontSize: 32, fontWeight: FontWeight.bold),
    );
  }

  Widget _passwordField(BuildContext context) {
    return TextField(
      controller: emailController,
      decoration: InputDecoration(
        hintText: "Enter Your Email Address",
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(20)),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
        ),
      ),
    );
  }

  Widget _LoginButton() {
    return Builder(
      builder: (context) {
        return BasicReactiveButton(
          onPressed: () {
            if (emailController.text.isEmpty) {
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text("Please enter email")));
              return;
            }

            context.read<ButtonBloc>().add(
              SendPasswordResetEmailEvent(emailController.text),
            );
          },
          title: "Continue",
        );
      },
    );
  }
}
