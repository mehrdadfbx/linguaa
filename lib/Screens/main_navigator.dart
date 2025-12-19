import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Screens/education_screen.dart';
import 'package:lingua/Screens/LevelMapScreen.dart';
import 'package:lingua/Screens/home_screen.dart';
import 'package:lingua/Screens/letsgoScreen.dart';
import 'package:lingua/Widget/custom_nav_bar.dart';

class MainNavigator extends StatefulWidget {
  const MainNavigator({super.key});

  @override
  State<MainNavigator> createState() => _MainNavigatorState();
}

class _MainNavigatorState extends State<MainNavigator> {
  int _selectedIndex = 0;

  // لیست صفحات که هر کدام Stateful هستند
  final List<Widget> _pages = [
    const HomeScreen(),
    const EducationScreen(),

    const EducationScreen(),
    const LevelMapScreen(),
    const WelcomeScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _onFabPressed() {
    setState(() {
      _selectedIndex = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    bool showBottomBar = _selectedIndex != 4;

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF3F6F4),
      body: IndexedStack(index: _selectedIndex, children: _pages),

      floatingActionButton: showBottomBar
          ? Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: const Color.fromARGB(
                      255,
                      248,
                      187,
                      96,
                    ).withOpacity(0.2),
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
                child: SvgPicture.asset(
                  'assets/SVG/Home.svg',
                  width: 30,
                  height: 30,
                ),
              ),
            )
          : null,

      floatingActionButtonLocation: showBottomBar
          ? FloatingActionButtonLocation.centerDocked
          : null,

      bottomNavigationBar: showBottomBar
          ? CustomNavBar(currentIndex: _selectedIndex, onTap: _onItemTapped)
          : null,
    );
  }
}
