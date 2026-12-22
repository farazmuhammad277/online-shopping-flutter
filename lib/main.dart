import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:online_shopping/core/configs/themes/app_theme.dart';
import 'package:online_shopping/firebase_options.dart';
import 'package:online_shopping/presentation/bloc/splashbloc/splash_bloc.dart';
import 'package:online_shopping/presentation/bloc/splashbloc/splash_event.dart';
import 'package:online_shopping/presentation/pages/splash.dart';
import 'package:online_shopping/service_locator.dart';

Future
<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // 1. Safe Firebase Initialization Block
  try {
    if (Firebase.apps.isEmpty) {
      await Firebase.initializeApp(
        options: DefaultFirebaseOptions.currentPlatform,
      );
    } else {
      Firebase.app();
    }
  } catch (e) {
    debugPrint("Firebase already initialized: $e");
  }

  // 2. Safe Service Locator Initializer
  try {
    await initializedDependency();
  } catch (e) {
    debugPrint("Dependency injection initialized with warning: $e");
  }

  // 3. Run the application
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SplashBloc()..add(CheckSplash()),
      child: MaterialApp(
        debugShowCheckedModeBanner: false,
        theme: AppTheme.appTheme,
        home: const SplashPage(),
      ),
    );
  }
}
