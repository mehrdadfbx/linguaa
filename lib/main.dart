import 'package:flutter/material.dart';
import 'package:lingua/Screens/main_navigator.dart';
import 'Screens/SplashScreen.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lingua',
      theme: ThemeData(
        fontFamily: 'Nunito', // فونت پیش‌فرض
      ),
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/home': (context) => const MainNavigator(),
      },
    );
  }
}
