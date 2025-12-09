import 'package:flutter/material.dart';

import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/Screens/letsgoScreen.dart';

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = const [WelcomeScreen()];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    bool showBottomBar = _selectedIndex != 4;

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF3F6F4),

      body: IndexedStack(index: _selectedIndex, children: _pages),

      floatingActionButton: showBottomBar
          ? FloatingActionButton(
              backgroundColor: Colors.orange,
              elevation: 0,
              shape: const CircleBorder(),
              onPressed: () => _onItemTapped(0),
              child: const Icon(
                Icons.home_outlined,
                size: 30,
                color: Colors.white,
              ),
            )
          : null,

      floatingActionButtonLocation: showBottomBar
          ? FloatingActionButtonLocation.centerDocked
          : null,

      bottomNavigationBar: showBottomBar ? _buildBottomNavBar() : null,
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 80,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BottomAppBar(
          color: Colors.white,
          elevation: 10,
          surfaceTintColor: Colors.transparent,
          height: 80,
          notchMargin: 12,
          shape: const CircularNotchedRectangle(),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _navItem('brand-github-copilot', 1),
              _navItem('school', 2),
              const SizedBox(width: 60),
              _navItem('directions', 3),
              _navItem('Profile1', 4),
            ],
          ),
        ),
      ),
    );
  }

  Widget _navItem(String icon, int index) {
    bool active = index == _selectedIndex;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: SizedBox(
        width: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              "assets/SVG/$icon.svg",
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                active ? Colors.black : Colors.grey[400]!,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 4),
            if (active)
              Container(
                width: 15,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}
