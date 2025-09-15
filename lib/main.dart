import 'package:e_commerce/ui/auth/login/login_screen.dart';
import 'package:e_commerce/ui/auth/register/register_screen.dart';
import 'package:e_commerce/ui/home/home_screen.dart';
import 'package:e_commerce/utils/app_routes.dart';
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatelessWidget{
   const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      initialRoute: AppRoutes.loginRoute,
      routes: {
        AppRoutes.loginRoute :(context)=>LoginScreen(),
        AppRoutes.registerRoute :(context)=>RegisterScreen(),
        AppRoutes.homeRoute :(context)=>HomeScreen(),

      },
    );
  }
}

