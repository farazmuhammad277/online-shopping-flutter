import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:online_shopping/core/configs/assets/app_images.dart';
import 'package:online_shopping/presentation/bloc/user_info_display_bloc/user_info_display_bloc.dart';
import 'package:online_shopping/presentation/bloc/user_info_display_bloc/user_info_display_state.dart';
import '../../../../common/helper/navigator/app_navigator.dart';
import '../../../../core/configs/assets/app_vectors.dart';
import '../../../../core/configs/themes/app_colors.dart';
import '../../../../domain/auth/entity/user.dart';
import '../../../bloc/user_info_display_bloc/user_info_display_event.dart';
import '../../cart/cart.dart';
import '../../settings/pages/settings.dart';

class Header extends StatelessWidget {
  const Header({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 40.0, right: 16, left: 16),
      child: BlocProvider(
        create: (context) => UserInfoDisplayBloc()..add(GetUserInfoEvent()),
        child: BlocBuilder<UserInfoDisplayBloc, UserInfoDisplayState>(
          builder: (context, state) {
            if (state.status == InfoStatus.loading) {
              return Center(child: CircularProgressIndicator());
            }
            if (state.status == InfoStatus.Success) {
              return Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  _profileImage(context,state.userInfo!,),
                  _gender(state.userInfo!),
                  _card(context),
                ],
              );
            }
            return SizedBox();
          },
        ),
      ),
    );
  }

  Widget _profileImage(BuildContext context,UserEntity user) {
    return GestureDetector(
      onTap: (){
        AppNavigator.push(context,const SettingPage());
      },
      child: Container(
        height: 40,
        width: 40,

        decoration: BoxDecoration(
          image: DecorationImage(
            image: user.image.isEmpty
                ? AssetImage(AppImages.profile)
                : NetworkImage(user.image),
          ),
          color: Colors.red,
          shape: BoxShape.circle,
        ),
      ),
    );
  }

  Widget _gender(UserEntity user) {
    {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 18.0),
        child: Container(
          height: 40,
          padding: const EdgeInsets.symmetric(horizontal: 16),
          decoration: BoxDecoration(
            color: AppColors.secondBackground,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Center(
            child: Text(
              user.gender,
              style: const TextStyle(fontWeight: FontWeight.w500, fontSize: 16),
            ),
          ),
        ),
      );
    }
  }

  Widget _card(BuildContext context) {
    return GestureDetector(
      onTap: () {
         AppNavigator.push(context, const CartPage());
      },
      child: Container(
        height: 40,
        width: 40,
        decoration: const BoxDecoration(
          color: AppColors.primary,
          shape: BoxShape.circle,
        ),
        child: SvgPicture.asset(AppVectors.bag, fit: BoxFit.none),
      ),
    );
  }
}
