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
      child: SizedBox(
        width: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/SVG/$svgAssetName.svg',
              width: 32,
              height: 32,
              colorFilter: ColorFilter.mode(
                isActive ? Colors.black : Colors.grey[400]!,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 1),
            if (isActive)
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

    const double notchRadius = 42; // افزایش شعاع برای گردی بیشتر
    final double notchCenterX = host.center.dx;
    final double notchTop = host.top;

    path.moveTo(host.left, host.top);

    // شروع قوس نرم‌تر قبل از ناچ
    path.quadraticBezierTo(
      host.left + 20,
      notchTop,
      notchCenterX - notchRadius - 24,
      notchTop,
    );

    // قوس ورودی ناچ (گردتر)
    path.quadraticBezierTo(
      notchCenterX - notchRadius,
      notchTop + 4,
      notchCenterX - notchRadius + 10,
      notchTop + 22,
    );

    // قوس دایره‌ای وسط ناچ
    path.arcToPoint(
      Offset(notchCenterX + notchRadius - 10, notchTop + 22),
      radius: const Radius.circular(50),
      clockwise: false,
    );

    // قوس خروجی ناچ (گردتر)
    path.quadraticBezierTo(
      notchCenterX + notchRadius,
      notchTop + 4,
      notchCenterX + notchRadius + 24,
      notchTop,
    );

    // قوس نرم بعد از ناچ
    path.quadraticBezierTo(host.right - 20, notchTop, host.right, notchTop);

    path.lineTo(host.right, host.bottom);
    path.lineTo(host.left, host.bottom);
    path.close();

    return path;
  }
}
