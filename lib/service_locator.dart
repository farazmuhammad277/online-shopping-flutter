import 'package:get_it/get_it.dart';
import 'package:online_shopping/data/auth/data_source/auth_firebase_services.dart';
import 'package:online_shopping/data/auth/repository/auth_repo_impl.dart';
import 'package:online_shopping/data/category/repository/category_repo_impl.dart';
import 'package:online_shopping/data/category/source/category_firebase_services.dart';
import 'package:online_shopping/data/order/data_source/order_firebase_services.dart';
import 'package:online_shopping/data/order/repository/OrderRepositoryImpl.dart';
import 'package:online_shopping/data/product/data_source/product_firebase_services.dart';
import 'package:online_shopping/data/product/repository/product_repo_impl.dart';
import 'package:online_shopping/domain/auth/repository/auth.dart';
import 'package:online_shopping/domain/auth/usecase/get_ages.dart';
import 'package:online_shopping/domain/auth/usecase/get_user.dart';
import 'package:online_shopping/domain/auth/usecase/is_logged_in.dart';
import 'package:online_shopping/domain/auth/usecase/send_password_reset_email.dart';
import 'package:online_shopping/domain/auth/usecase/signin.dart';
import 'package:online_shopping/domain/auth/usecase/signup.dart'
    show SignupUsecase;
import 'package:online_shopping/domain/category/repository/category.dart';
import 'package:online_shopping/domain/category/usecases/categories.dart';
import 'package:online_shopping/domain/order/repository/order.dart';
import 'package:online_shopping/domain/order/usecases/add_to_cart_usecase.dart';
import 'package:online_shopping/domain/order/usecases/get_orders_usecase.dart';
import 'package:online_shopping/domain/order/usecases/order_registration.dart';
import 'package:online_shopping/domain/order/usecases/remove_cart_products_usecase.dart';
import 'package:online_shopping/domain/product/repository/product.dart';
import 'package:online_shopping/domain/product/usecase/add_or_remove_favourite_product.dart';
import 'package:online_shopping/domain/product/usecase/get_favourite_products.dart';
import 'package:online_shopping/domain/product/usecase/is_favourite.dart';
import 'package:online_shopping/domain/product/usecase/product_usecase.dart';
import 'package:online_shopping/presentation/bloc/cart_products_display_bloc/cart_product_display_bloc.dart';

import 'domain/order/usecases/get_cart_products.dart';
import 'domain/product/usecase/get_new_in.dart';
import 'domain/product/usecase/get_prdouct_by_category_id.dart';
import 'domain/product/usecase/get_product_by_title.dart';

final s1 = GetIt.instance;

Future<void> initializedDependency() async {
  // 🟢 Services (Changed to Lazy Singletons)
  s1.registerLazySingleton<AuthFirebaseServices>(
    () => AuthFirebaseServicesImpl(),
  );
  s1.registerLazySingleton<CategoryFirebaseServices>(
    () => CategoryFirebaseServicesImpl(),
  );
  s1.registerLazySingleton<ProductFirebaseServices>(
    () => ProductFirebaseServicesImpl(),
  );

  s1.registerLazySingleton<OrderFirebaseServices>(
        () => OrderFirebaseServicesImpl(),
  );

  s1.registerLazySingleton<OrderRepository>(
        () => Orderrepositoryimpl(),
  );

  // 🟢 Repositories (Changed to Lazy Singletons)
  s1.registerLazySingleton<AuthRepository>(
    () => AuthRepoImpl(remote: s1<AuthFirebaseServices>()),
  );
  s1.registerLazySingleton<CategoryRepository>(() => CategoryRepoImpl());
  s1.registerLazySingleton<ProductRepository>(() => ProductRepoImpl());

  // 🟢 Use Cases (Changed to Lazy Singletons)
  s1.registerLazySingleton<SignupUsecase>(
    () => SignupUsecase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<GetAgesUseCase>(
    () => GetAgesUseCase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<SigninUsecase>(
    () => SigninUsecase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<SendPasswordResetEmailCase>(
    () => SendPasswordResetEmailCase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<isLoggedInUseCase>(
    () => isLoggedInUseCase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<GetUserUseCase>(
    () => GetUserUseCase(s1<AuthRepository>()),
  );
  s1.registerLazySingleton<CategoryUseCases>(() => CategoryUseCases());
  s1.registerLazySingleton<GetTopSellingUsecase>(() => GetTopSellingUsecase());
  s1.registerLazySingleton<GetNewInUseCase>(() => GetNewInUseCase());
  s1.registerLazySingleton<GetProductByCategoryIdUseCase>(() => GetProductByCategoryIdUseCase());
  s1.registerLazySingleton<GetProductByTitleUseCase>(() => GetProductByTitleUseCase());
  s1.registerLazySingleton<AddToCartUsecase>(() => AddToCartUsecase());
  s1.registerLazySingleton<GetCartProductsUsecase>(() => GetCartProductsUsecase());
  s1.registerLazySingleton<RemoveCartProductsUsecase>(() => RemoveCartProductsUsecase());
  s1.registerLazySingleton<OrderRegistrationUsecase>(() => OrderRegistrationUsecase());
  s1.registerLazySingleton<AddOrRemoveFavouriteProductUseCase>(() => AddOrRemoveFavouriteProductUseCase());
  s1.registerLazySingleton<IsFavouriteUseCase>(() => IsFavouriteUseCase());

  s1.registerLazySingleton<GetFavouriteProductUseCase>(() => GetFavouriteProductUseCase());
  s1.registerLazySingleton<GetOrdersUseCase>(() => GetOrdersUseCase());



  s1.registerFactory<CartProductDisplayBloc>(
        () => CartProductDisplayBloc(
      getCartProductsUsecase: s1<GetCartProductsUsecase>(),
      removeCartProductsUsecase: s1<RemoveCartProductsUsecase>(),
    ),
  );




}
