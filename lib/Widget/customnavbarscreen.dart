import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class SmoothDeepNotch extends NotchedShape {
  final double radius;

  const SmoothDeepNotch({this.radius = 30});

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    // اگر دکمه‌ای نبود، یک مستطیل گرد ساده بکش
    if (guest == null) {
      return Path()
        ..addRRect(RRect.fromRectAndRadius(host, Radius.circular(radius)));
    }

    // تغییر مهم ۱: محاسبه مرکز دقیق بر اساس خود نویگیشن بار (نه دکمه شناور)
    // این کار باعث می‌شود ناچ دقیقاً در وسط کادر سفید قرار گیرد
    final double notchCenterX = host.width / 2.0;

    // تنظیمات ابعاد ناچ
    const double notchDepth = 40; // عمق ناچ
    const double notchWidth = 70; // عرض دهانه ناچ از مرکز به هر طرف

    // نقاط شروع و پایان منحنی روی خط بالایی
    final double xStart = notchCenterX - notchWidth;
    final double xEnd = notchCenterX + notchWidth;

    final double yTop = host.top;
    final double yBottom = host.top + notchDepth;

    // رسم مسیر
    final Path path = Path()
      ..moveTo(host.left, yTop)
      ..lineTo(xStart, yTop)
      // منحنی سمت چپ (از بالا به پایین)
      ..cubicTo(
        xStart + 30,
        yTop, // نقطه کنترل اول
        notchCenterX - 30,
        yBottom, // نقطه کنترل دوم
        notchCenterX,
        yBottom, // نقطه مقصد (دقیقاً زیر FAB)
      )
      // منحنی سمت راست (از پایین به بالا)
      ..cubicTo(
        notchCenterX + 30,
        yBottom, // نقطه کنترل اول
        xEnd - 30,
        yTop, // نقطه کنترل دوم
        xEnd,
        yTop, // نقطه مقصد
      )
      ..lineTo(host.right, yTop)
      ..lineTo(host.right, host.bottom)
      ..lineTo(host.left, host.bottom)
      ..close();

    return path;
  }
}

class CustomNavBarScreen extends StatefulWidget {
  const CustomNavBarScreen({super.key});

  @override
  State<CustomNavBarScreen> createState() => _CustomNavBarScreenState();
}

class _CustomNavBarScreenState extends State<CustomNavBarScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const Center(child: Text("خانه")),
    const Center(child: Text("قورباغه")),
    const Center(child: Text("آموزش")),
    const Center(child: Text("مسیر")),
    const Center(child: Text("ربات")),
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
              color: Colors.orange.withOpacity(0.2), // رنگ سایه نارنجی
              blurRadius: 2, // میزان محو شدن
              spreadRadius: 2, // میزان گسترش سایه
              offset: const Offset(0, 4), // جابجایی سایه (پایین)
            ),
            BoxShadow(
              color: Colors.orange.withOpacity(0.2), // سایه نرم‌تر
              blurRadius: 20,
              spreadRadius: 5,
              offset: const Offset(0, 8),
            ),
          ],
        ),
        child: FloatingActionButton(
          backgroundColor: Colors.orange,
          elevation:
              0, // ا elevation اصلی را صفر می‌کنیم چون خودمان سایه می‌دهیم
          shape: const CircleBorder(),
          onPressed: _onFabPressed,
          child: const Icon(Icons.home_outlined, size: 30, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      bottomNavigationBar: Container(
        margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
        child: PhysicalModel(
          color: Colors.transparent,
          borderRadius: BorderRadius.circular(30),
          clipBehavior: Clip.antiAlias,
          child: BottomAppBar(
            color: Colors.white,
            notchMargin: 12, // کاهش margin برای تطبیق بهتر
            shape: const SmoothDeepNotch(),
            child: SizedBox(
              height: 70,
              child: // در متد buildNav ها تغییری لازم نیست، اما Row را اینگونه چک کنید:
              Row(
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
