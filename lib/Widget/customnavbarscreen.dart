import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SmoothDeepNotch extends NotchedShape {
  final double radius;

  const SmoothDeepNotch({this.radius = 30});
  // این را جایگزین getOuterPath فعلی در کلاس SmoothDeepNotch کنید:

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    final radius = this.radius; // 30.0

    if (guest == null) {
      return Path()
        ..addRRect(RRect.fromRectAndRadius(host, Radius.circular(radius)));
    }

    final double notchCenterX = host.width / 2.0;
    const double notchDepth = 40;
    const double notchWidth = 70;

    final double xStart = notchCenterX - (notchWidth / 2); // تقسیم notchWidth
    final double xEnd = notchCenterX + (notchWidth / 2); // تقسیم notchWidth
    final double yTop = host.top;
    final double yBottom = host.top + notchDepth;

    final Path path = Path()
      // شروع از بالا-چپ و گرد کردن گوشه بالا-چپ
      ..moveTo(host.left + radius, yTop)
      ..arcToPoint(
        Offset(host.left, yTop + radius),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      ..lineTo(host.left, host.bottom - radius)
      ..arcToPoint(
        Offset(host.left + radius, host.bottom),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      // ادامه به پایین-راست و گرد کردن گوشه پایین-راست
      ..lineTo(host.right - radius, host.bottom)
      ..arcToPoint(
        Offset(host.right, host.bottom - radius),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      // ادامه به بالا-راست و گرد کردن گوشه بالا-راست
      ..lineTo(host.right, yTop + radius)
      ..arcToPoint(
        Offset(host.right - radius, yTop),
        radius: Radius.circular(radius),
        clockwise: true,
      )
      // ادامه تا شروع فرورفتگی
      ..lineTo(xEnd, yTop)
      ..cubicTo(
        notchCenterX + 30,
        yBottom,
        notchCenterX - 30,
        yBottom,
        notchCenterX,
        yBottom,
      )
      // ادامه از فرورفتگی
      ..cubicTo(notchCenterX - 30, yBottom, xStart + 30, yTop, xStart, yTop)
      ..lineTo(host.left + radius, yTop)
      ..close();

    return path;
  }
}

class CustomNavBar extends StatefulWidget {
  final Widget homePage;
  final Widget frogPage;
  final Widget learnPage;
  final Widget routePage;
  final Widget profilePage;
  final int initialIndex;

  const CustomNavBar({
    super.key,
    required this.homePage,
    required this.frogPage,
    required this.learnPage,
    required this.routePage,
    required this.profilePage,
    this.initialIndex = 0,
  });

  @override
  State<CustomNavBar> createState() => _CustomNavBarState();
}

class _CustomNavBarState extends State<CustomNavBar> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.initialIndex;
  }

  List<Widget> get _pages => [
    widget.homePage,
    widget.frogPage,
    widget.learnPage,
    widget.routePage,
    widget.profilePage,
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onFabPressed() => _onItemTapped(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFE5E5E5),
      body: _pages[_selectedIndex],

      floatingActionButton: Container(
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          boxShadow: [
            BoxShadow(
              color: Colors.orange.withOpacity(0.2),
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
          child: const Icon(Icons.home_outlined, size: 30, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        height: 80,

        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: PhysicalModel(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          clipBehavior: Clip.antiAlias,
          child: BottomAppBar(
            color: Colors.white,
            notchMargin: 12,
            shape: const SmoothDeepNotch(),
            child: SizedBox(
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _buildNav('brand-github-copilot', 1)),
                  Expanded(child: _buildNav('school', 2)),
                  const SizedBox(width: 60),
                  Expanded(child: _buildNav('directions', 3)),
                  Expanded(child: _buildNav('Profile1', 4)),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNav(String svgAssetName, int index) {
    bool isActive = index == _selectedIndex;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        IconButton(
          icon: SvgPicture.asset(
            'assets/SVG/$svgAssetName.svg',
            width: 28,
            height: 28,
            color: isActive
                ? const Color.fromARGB(255, 0, 0, 0)
                : Colors.grey[400],
          ),
          onPressed: () => _onItemTapped(index),
        ),
        if (isActive)
          Container(
            width: 15,
            height: 5,
            decoration: BoxDecoration(
              color: Colors.orange,
              borderRadius: BorderRadius.circular(10),
            ),
          ),
      ],
    );
  }
}
