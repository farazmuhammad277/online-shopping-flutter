import 'package:equatable/equatable.dart';
import 'package:online_shopping/domain/order/entities/product_ordered.dart';
enum AppStatus { initial,loading, success, fail }


 class CartProductDisplayState extends Equatable{
  final List<ProductOrderedEntity> productsOrderedEntity;

  final AppStatus appStatus;
  const CartProductDisplayState({ this.productsOrderedEntity=const[],this.appStatus=AppStatus.initial});

  CartProductDisplayState copyWith({List<ProductOrderedEntity>? productOrderedEntity,
    AppStatus? appStatus})
  {
    return CartProductDisplayState(appStatus: appStatus??this.appStatus,
    productsOrderedEntity: productOrderedEntity?? this.productsOrderedEntity);
  }

  @override
  List<Object?> get props => [appStatus,productsOrderedEntity];
}

