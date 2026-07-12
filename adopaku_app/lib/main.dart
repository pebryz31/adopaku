import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'controllers/auth_controller.dart';
import 'controllers/cat_controller.dart';
import 'controllers/favorite_controller.dart';
import 'core/app_colors.dart';
import 'views/screens/splash_screen.dart';

void main() {
  runApp(const AdopakuApp());
}

class AdopakuApp extends StatelessWidget {
  const AdopakuApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => AuthController()),
        ChangeNotifierProvider(create: (_) => CatController()),
        ChangeNotifierProvider(create: (_) => FavoriteController()),
      ],
      child: MaterialApp(
        title: 'Adopaku',
        debugShowCheckedModeBanner: false,
        theme: ThemeData(
          useMaterial3: true,
          scaffoldBackgroundColor: AppColors.background,
          colorScheme: ColorScheme.fromSeed(
            seedColor: AppColors.primary,
            primary: AppColors.primary,
            surface: AppColors.background,
          ),
          fontFamily: 'Roboto',
        ),
        home: const SplashScreen(),
      ),
    );
  }
}
