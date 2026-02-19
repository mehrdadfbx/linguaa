import 'package:flutter/material.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:provider/provider.dart';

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
    bool isProfile = index == 4;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Center(
        child: SizedBox(
          width: 50,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              TweenAnimationBuilder<double>(
                tween: Tween(end: isActive ? 1.0 : 0.0),
                duration: const Duration(milliseconds: 300),
                curve: Curves.fastOutSlowIn,
                builder: (context, value, child) {
                  return Transform.translate(
                    offset: Offset(0, -3 * value),
                    child: isProfile
                        ? Consumer<AvatarProvider>(
                            builder: (context, provider, _) {
                              return CircleAvatar(
                                radius: 16,
                                backgroundImage: AssetImage(
                                  AvatarProvider.avatars[provider
                                      .mainAvatarIndex],
                                ),
                              );
                            },
                          )
                        : Image.asset(
                            'assets/SVG/$svgAssetName.png',
                            width: 32,
                            height: 32,
                            color: isActive ? Colors.black : Colors.grey,
                          ),
                  );
                },
              ),
              const SizedBox(height: 4),
              AnimatedScale(
                scale: isActive ? 1.0 : 0.0,
                duration: const Duration(milliseconds: 400),
                curve: Curves.elasticOut,
                child: Container(
                  width: 16,
                  height: 4,
                  decoration: BoxDecoration(
                    color: Colors.orange,
                    borderRadius: BorderRadius.circular(2),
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
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 80,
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
          child: Transform.translate(
            offset: const Offset(0, 12),
            child: SizedBox(
              height: 80,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  _buildNav('brand-github-copilot', 1),
                  _buildNav('school', 2),
                  const SizedBox(width: 50),
                  _buildNav('directions', 3),
                  _buildNav('Profile', 4), // آیکون پروفایل
                ],
              ),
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
