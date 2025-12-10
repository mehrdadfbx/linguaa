import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomNavBar extends StatelessWidget {
  final int currentIndex;
  final Function(int) onTap;

  const CustomNavBar({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  Widget _buildNav(String svgAssetName, int index) {
    bool isActive = index == currentIndex;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque, // برای عملکرد بهتر کلیک
      child: SizedBox(
        width: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // بخش آیکون با انیمیشن رنگ و حرکت جزئی
            TweenAnimationBuilder<double>(
              tween: Tween(end: isActive ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 300),
              curve: Curves.fastOutSlowIn,
              builder: (context, value, child) {
                return Transform.translate(
                  // آیکون وقتی فعال است کمی به بالا می‌رود
                  offset: Offset(0, -2 * value),
                  child: SvgPicture.asset(
                    'assets/SVG/$svgAssetName.svg',
                    width: 32,
                    height: 32,
                    colorFilter: ColorFilter.mode(
                      // انیمیشن تغییر رنگ
                      Color.lerp(Colors.grey[400], Colors.black, value)!,
                      BlendMode.srcIn,
                    ),
                  ),
                );
              },
            ),

            const SizedBox(height: 4),

            // انیمیشن پیشرفته نشانگر نارنجی
            AnimatedScale(
              scale: isActive ? 1.0 : 0.0, // تغییر مقیاس از 0 به 1
              duration: const Duration(
                milliseconds: 400,
              ), // زمان کمی بیشتر برای حس نرمی
              curve: Curves.elasticOut, // منحنی فنری برای پرش جذاب
              child: Container(
                width: 16, // عرض ثابت (بهینه برای پرفورمنس)
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(2),
                  // اضافه کردن سایه برای افکت نئونی/درخشان
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.5),
                      blurRadius: 6,
                      spreadRadius: 1,
                      offset: const Offset(0, 1),
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 90,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BottomAppBar(
          color: Colors.white,
          elevation: 10,
          shadowColor: Colors.black.withOpacity(0.1),
          surfaceTintColor: Colors.transparent,
          padding: EdgeInsets.zero,
          shape: const _SmoothNotchShape(),
          child: SizedBox(
            height: 90,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                _buildNav('brand-github-copilot', 1),
                _buildNav('school', 2),
                const SizedBox(width: 50),
                _buildNav('directions', 3),
                _buildNav('Profile1', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _SmoothNotchShape extends NotchedShape {
  const _SmoothNotchShape();

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    final Path path = Path();

    const double notchRadius = 42;
    final double notchCenterX = host.center.dx;
    final double notchTop = host.top;

    path.moveTo(host.left, host.top);

    path.quadraticBezierTo(
      host.left + 20,
      notchTop,
      notchCenterX - notchRadius - 24,
      notchTop,
    );

    path.quadraticBezierTo(
      notchCenterX - notchRadius,
      notchTop + 4,
      notchCenterX - notchRadius + 10,
      notchTop + 22,
    );

    path.arcToPoint(
      Offset(notchCenterX + notchRadius - 10, notchTop + 22),
      radius: const Radius.circular(50),
      clockwise: false,
    );

    path.quadraticBezierTo(
      notchCenterX + notchRadius,
      notchTop + 4,
      notchCenterX + notchRadius + 24,
      notchTop,
    );

    path.quadraticBezierTo(host.right - 20, notchTop, host.right, notchTop);

    path.lineTo(host.right, host.bottom);
    path.lineTo(host.left, host.bottom);
    path.close();

    return path;
  }
}

const Color kPrimaryGreen = Color(0xFF38B284);
const Color kAccentYellow = Color(0xFFFDCB61);
const Color kBackgroundGray = Color(0xFFF4F5F9);
const Color kLightGreen = Color(0xFFE5F5EF);
const Color kDarkText = Color(0xFF333333);
const Color kLightText = Color(0xFF999999);
const Color kOffWhiteBackground = Color(0xFFF3F6F4);
const Color kSecondaryBlue = Color(0xFF5A94FF);
const Color kCourseIconBackground = Color(0xFFDFFBEC);
const Color kIconGold = Color(0xFFB39F80);
