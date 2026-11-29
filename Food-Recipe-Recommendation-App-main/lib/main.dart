import 'package:flutter/material.dart';
import 'package:firebase_core/firebase_core.dart';

import 'package:quick_recipe_app/services/auth_service.dart';
import 'package:quick_recipe_app/screens/login_screen.dart';
import 'package:quick_recipe_app/screens/register_screen.dart';
import 'package:quick_recipe_app/screens/home_screen.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp();

  await AuthService.initialize();

  runApp(const QuickRecipeApp());
}

class QuickRecipeApp extends StatelessWidget {
  const QuickRecipeApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quick Recipe',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primaryColor: Colors.deepOrange,
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(
          seedColor: Colors.deepOrange,
          brightness: Brightness.light,
        ),
        fontFamily: 'Roboto',
      ),
      home: const _AuthWrapper(),
      routes: {
        '/login': (_) => const LoginScreen(),
        '/register': (_) => const RegisterScreen(),
        '/home': (_) => const HomeScreen(),
      },
    );
  }
}

class _AuthWrapper extends StatelessWidget {
  const _AuthWrapper({super.key});

  Future<Widget> _resolveStartScreen() async {
    if (await AuthService.isLoggedIn()) {
      return const HomeScreen();
    }

    if (await AuthService.isFirstTimeUser()) {
      return const RegisterScreen();
    }

    return const LoginScreen();
  }

  @override
  Widget build(BuildContext context) {
    return FutureBuilder<Widget>(
      future: _resolveStartScreen(),
      builder: (context, snapshot) {
        if (!snapshot.hasData) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(
                color: Colors.deepOrange,
              ),
            ),
          );
        }

        return snapshot.data!;
      },
    );
  }
}