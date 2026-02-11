// MainNavigator.dart
import 'package:flutter/material.dart';
import 'package:lingua/Courses_screen/courses_screen.dart';
import 'package:lingua/Screens/LevelMapScreen.dart';
import 'package:lingua/Screens/home_screen.dart';
import 'package:lingua/Profile_screen/profile_screen.dart';
import 'package:lingua/Courses_screen/IntermediateB1.dart';
import 'package:lingua/Courses_screen/ElementaryA2.dart';
import 'package:lingua/Courses_screen/Upper%20Intermediate%20B2.dart';
import 'package:lingua/Widget/custom_nav_bar.dart';

class MainNavigator extends StatefulWidget {
  final String?
  initialLevel; // سطح اولیه وقتی از named constructor استفاده می‌کنیم

  const MainNavigator({super.key, this.initialLevel});

  // named constructor برای ایجاد MainNavigator با سطح مشخص
  factory MainNavigator.withLevel(String level) {
    return MainNavigator(initialLevel: level);
  }

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;
  String? _selectedLevel;

  @override
  void initState() {
    super.initState();
    // اگر initialLevel داده شده بود، آن را تنظیم کن
    if (widget.initialLevel != null) {
      _selectedLevel = widget.initialLevel;
      _selectedIndex = 1; // برو به صفحه Courses
    }
  }

  // صفحات اصلی ناوبری
  final List<Widget> _pages = [
    const HomeScreen(),
    const CourseScreen(),
    const CourseScreen(),
    const LevelMapScreen(),
    const ProfilesPage(),
  ];

  // تابع برای تغییر سطح از طریق callback
  void _changeLevel(String level) {
    setState(() {
      _selectedLevel = level;
      _selectedIndex = 1; // برو به صفحه Courses
    });
  }

  // تابع برای دریافت صفحه فعلی با توجه به سطح انتخاب شده
  Widget _getCurrentPage() {
    if (_selectedIndex == 1 && _selectedLevel != null) {
      // اگر در صفحه Courses هستیم و سطحی انتخاب شده، صفحه مربوطه را نمایش بده
      switch (_selectedLevel) {
        case 'Beginner A1':
          return const CourseScreen();
        case 'Elementary A2':
          return const ElementaryA2();
        case 'Intermediate B1':
          return const IntermediateB1();
        case 'Upper Intermediate B2':
          return const UpperIntermediateB2();
        case 'Advanced C1':
          return const ElementaryA2(); // TODO: تغییر به صفحه مناسب
        case 'Proficiency C2':
          return const ElementaryA2(); // TODO: تغییر به صفحه مناسب
        default:
          return const CourseScreen();
      }
    }

    // در غیر این صورت صفحه اصلی ناوبری را برگردان
    return _pages[_selectedIndex];
  }

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
      // اگر به صفحه Courses برگشتیم، سطح انتخاب شده را حفظ کنیم
      if (index != 1) {
        _selectedLevel = null;
      }
    });
  }

  void _onFabPressed() {
    setState(() {
      _selectedIndex = 0;
      _selectedLevel = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF3F6F4),
      body: _getCurrentPage(),
      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: const Color.fromARGB(255, 248, 187, 96).withOpacity(0.2),
              blurRadius: 2,
              spreadRadius: 2,
              offset: const Offset(0, 4),
            ),
            BoxShadow(
              color: Colors.orange.withOpacity(0.2),
              blurRadius: 20,
              spreadRadius: 5,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.orange,
          elevation: 0,
          shape: const CircleBorder(),
          onPressed: _onFabPressed,
          child: Image.asset('assets/SVG/Home.png', width: 32, height: 32),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: CustomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}
