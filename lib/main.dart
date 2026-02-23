import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:testproject/controllers/authcontroller.dart';
import 'package:testproject/views/auth/login.dart';
import 'package:testproject/views/marketplace/marketplace_screen.dart';
import 'package:testproject/views/auth/signup.dart';

void main() {
  Get.put(AuthController());
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Marketplace App',
      theme: ThemeData(primarySwatch: Colors.blue),
      initialRoute: '/login',
      getPages: [
        GetPage(name: '/login', page: () => LoginScreen()),
        GetPage(name: '/signup', page: () => SignupScreen()),
        GetPage(name: '/marketplace', page: () => MarketplaceScreen()),
      ],
    );
  }
}