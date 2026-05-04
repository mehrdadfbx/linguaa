import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingua/Profile_screen/TextScale_Provider.dart';
import 'package:lingua/Profile_screen/UserProvider%20.dart';
import 'package:lingua/Screens/SplashScreen.dart';
import 'package:lingua/Screens/letsgoScreen.dart';
import 'package:lingua/cubit/auth_cubit.dart';
import 'package:provider/provider.dart';
import 'package:lingua/Courses_screen/ElementaryA2.dart';
import 'package:lingua/Courses_screen/IntermediateB1.dart';
import 'package:lingua/Courses_screen/Upper%20Intermediate%20B2.dart';
import 'package:lingua/Courses_screen/courses_screen.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:lingua/Profile_screen/profile_screen.dart';
import 'package:lingua/Screens/LevelMapScreen.dart';
import 'package:lingua/Screens/home_screen.dart';
import 'package:lingua/Screens/main_navigator.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final initialScale = await TextScaleProvider.loadInitialScale();
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (context) => AvatarProvider()),
        ChangeNotifierProvider(create: (context) => UserProvider()),
        ChangeNotifierProvider(
          create: (context) => TextScaleProvider(initialScale: initialScale),
        ),
        // اضافه کردن BlocProvider برای AuthCubit
        BlocProvider(create: (context) => AuthCubit()),
      ],
      child: const MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Lingua',
      theme: ThemeData(
        fontFamily: 'Nunito',
        pageTransitionsTheme: const PageTransitionsTheme(
          builders: {
            TargetPlatform.android: FadeUpwardsPageTransitionsBuilder(),
            TargetPlatform.iOS: CupertinoPageTransitionsBuilder(),
          },
        ),
        primarySwatch: Colors.green,
        scaffoldBackgroundColor: const Color(0xFFF3F6F4),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF3F6F4),
          elevation: 0,
          centerTitle: false,
        ),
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
      builder: (context, child) {
        // گوش دادن به تغییرات TextScaleProvider و اعمال scale به MediaQuery
        final textScale = context.watch<TextScaleProvider>().scale;
        return MediaQuery(
          data: MediaQuery.of(context).copyWith(textScaleFactor: textScale),
          child: child!,
        );
      },
      initialRoute: '/splash',
      routes: {
        '/splash': (context) => const SplashScreen(),
        '/': (context) => const MainNavigator(),
        '/home': (context) => const HomeScreen(),
        '/courses': (context) => const CourseScreen(),
        '/beginner-a1': (context) => const CourseScreen(),
        '/elementary-a2': (context) => const ElementaryA2(),
        '/intermediate-b1': (context) => const IntermediateB1(),
        '/upper-intermediate-b2': (context) => const UpperIntermediateB2(),
        '/level-map': (context) => const LevelMapScreen(),
        '/profile': (context) => ProfilesPage(),
        '/letsgo': (context) => WelcomeScreen(),
      },
    );
  }
}
