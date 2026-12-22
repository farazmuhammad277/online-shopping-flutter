
import 'package:equatable/equatable.dart';
import 'package:online_shopping/data/order/models/order_registration_req.dart';
import '../../../data/auth/model/user_cre_req.dart';
import '../../../data/auth/model/user_signin_req.dart';
import '../../../data/order/models/add_to_cart_req.dart';

abstract class ButtonEvent extends Equatable {
  @override
  List<Object?> get props => [];
}

class SignUpEvent extends ButtonEvent {
  final UserCreation user;

  SignUpEvent(this.user);

  @override
  List<Object?> get props => [user];
}

class LoginEvent extends ButtonEvent {
  final UserSigninReq user;

  LoginEvent(this.user);
  @override
  List<Object?> get props => [user];
}

class SendPasswordResetEmailEvent extends ButtonEvent {
  final String email;

  SendPasswordResetEmailEvent(this.email);
  @override
  List<Object?> get props => [email];
}

class AddToCartButtonEvent extends ButtonEvent{
  final AddToCartReq addToCartReq;

  AddToCartButtonEvent({required this.addToCartReq,});
  @override
  // TODO: implement props
  List<Object?> get props => [addToCartReq];
}

class CheckOutButtonEvent extends ButtonEvent{
  final OrderRegistrationReq orderRegistrationReq;


  CheckOutButtonEvent({required this.orderRegistrationReq});
  @override
  List<Object?> get props => [orderRegistrationReq];
}
