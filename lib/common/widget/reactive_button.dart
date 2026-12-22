import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/button_bloc/button_bloc.dart';
import '../bloc/button_bloc/button_state.dart';


class BasicReactiveButton extends StatelessWidget {
  final VoidCallback onPressed;
  final String title;
  final Widget? content;
  final double? height;
  final double? width;
  final Color? color;
  const BasicReactiveButton({
    required this.onPressed,
    this.title = '',
    this.height,
    this.width,
    this.content,
    this.color = Colors.grey,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ButtonBloc, ButtonState>(
      builder: (context, state) {
        if (state.status == ButtonStatus.loading) {
          return _loading();
        }
        return _initial();
      },
    );
  }

  Widget _initial() {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size.fromHeight(height ?? 50),
      ),
      child:
          content ??
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontWeight: FontWeight.w400,
            ),
          ),
    );
  }

  Widget _loading() {
    return ElevatedButton(
      onPressed: onPressed,
      style: ElevatedButton.styleFrom(
        backgroundColor: color,
        minimumSize: Size.fromHeight(height ?? 50),
      ),
      child: CircularProgressIndicator(),
    );
  }
}
