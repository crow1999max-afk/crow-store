import 'dart:async';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:crow_store/getX/get_language.dart';
import 'package:crow_store/views/calculator/calculator.dart';
import 'package:crow_store/views/home_screen/home_screen.dart';
import 'package:crow_store/views/log_in/log_in.dart';
import 'package:crow_store/views/video_live_news/video_live_news.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'getX/display_language.dart';
import 'getX/languages.dart';
import 'model/cart_class.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await CartManager().loadCartFromLocalStorage();
  runApp(MyApp());
}

class MyApp extends StatefulWidget {
  const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {
  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      theme: ThemeData(
        brightness: Brightness.light,
        primaryColor: const Color(0xFFC62828),
        scaffoldBackgroundColor: const Color(0xFFF5F5F5),
        fontFamily: 'Cairo',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFC62828),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      darkTheme: ThemeData(
        brightness: Brightness.dark,
        primaryColor: const Color(0xFFC62828),
        scaffoldBackgroundColor: const Color(0xFF0B1020),
        fontFamily: 'Cairo',
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFF151C30),
          foregroundColor: Colors.white,
          elevation: 0,
        ),
      ),
      themeMode: ThemeMode.light,
      debugShowCheckedModeBanner: false,
      translations: Languages(),
      fallbackLocale: const Locale('ar', 'IQ'),
      locale: const Locale('ar', 'IQ'),
      title: 'متجر الغراب',
      home: const SplashScreen(),
    );
  }
}