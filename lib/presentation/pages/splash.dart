import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:online_shopping/common/helper/navigator/app_navigator.dart';
import 'package:online_shopping/core/configs/themes/app_colors.dart';
import 'package:online_shopping/presentation/pages/Home/home/home_page.dart';
import 'package:online_shopping/presentation/pages/signin.dart';

import '../../core/configs/assets/app_vectors.dart';
import '../bloc/splashbloc/splash_bloc.dart';

class SplashPage extends StatelessWidget {
  const SplashPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocListener<SplashBloc, SplashState>(
      listener: (context, state) {
        if (state.status == SplashStatus.UnAuthenticated) {
          AppNavigator.pushReplacement(context, SignInPage());
        }
        if (state.status == SplashStatus.Authenticated) {
          AppNavigator.pushReplacement(context, HomePage());
        }
      },
      child: Scaffold(
        backgroundColor: AppColors.primary,
        body: Center(child: SvgPicture.asset(AppVectors.appLogo)),
      ),
    );
  }
}
