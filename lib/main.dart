import 'package:flutter/material.dart';
import 'package:flutter/services.dart'; // برای مدیریت وضعیت سیستم
import 'package:lingua/Screens/login_screen.dart';
import 'package:lingua/Screens/main_navigator.dart';
import 'package:lingua/Screens/SplashScreen.dart';

void main() {
  // بهینه‌سازی‌های اجرا قبل از شروع برنامه
  WidgetsFlutterBinding.ensureInitialized();

  // تنظیم جهت صفحه (اختیاری - برای حالت landscape)
  // SystemChrome.setPreferredOrientations([DeviceOrientation.portraitUp]);

  // فعال کردن رندرینگ ساده‌تر برای کارایی بهتر
  // RendererBinding.instance?.setSemanticsEnabled(false);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lingua',

      // بهینه‌سازی‌های ThemeData
      theme: ThemeData(
        fontFamily: 'Nunito',

        // کاهش انیمیشن‌های پیش‌فرض برای کارایی بهتر
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),

        // استفاده از رنگ‌های ثابت برای کاهش محاسبات
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF3F6F4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF3F6F4),
          elevation: 0,
          centerTitle: false,
        ),

        // بهینه‌سازی تایپوگرافی
        textTheme: const TextTheme(
          displayLarge: TextStyle(fontFamily: 'Nunito'),
          displayMedium: TextStyle(fontFamily: 'Nunito'),
          displaySmall: TextStyle(fontFamily: 'Nunito'),
          headlineMedium: TextStyle(fontFamily: 'Nunito'),
          headlineSmall: TextStyle(fontFamily: 'Nunito'),
          titleLarge: TextStyle(fontFamily: 'Nunito'),
          bodyLarge: TextStyle(fontFamily: 'Nunito'),
          bodyMedium: TextStyle(fontFamily: 'Nunito'),
        ),
      ),

      // استفاده از MaterialApp.router برای کارایی بهتر در ناوبری
      // اگر فقط دو صفحه دارید، همین روش فعلی خوب است
      initialRoute: '/',
      routes: {
        '/': (context) => const SplashScreen(),
        '/login': (context) => const LoginScreen(),
        '/home': (context) => const MainNavigator(),
      },

      // فعال کردن performance overlay در حالت توسعه (اختیاری)
      // builder: (context, child) {
      //   return MediaQuery(
      //     data: MediaQuery.of(context).copyWith(
      //       // جلوگیری از تغییر سایز فونت با تنظیمات سیستم
      //       textScaleFactor: 1.0,
      //     ),
      //     child: child ?? const SizedBox(),
      //   );
      // },
    );
  }
}
