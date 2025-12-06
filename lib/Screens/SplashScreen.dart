import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<double> _scaleAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );

    _scaleAnimation = Tween<double>(begin: 1.0, end: 0.0).animate(
      CurvedAnimation(parent: _controller, curve: Curves.fastOutSlowIn),
    );

    // شروع انیمیشن پس از 2 ثانیه
    Future.delayed(const Duration(milliseconds: 2000), () {
      if (mounted) {
        _controller.forward().then((_) {
          Navigator.pushReplacementNamed(context, '/home');
        });
      }
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          /// ✅ بک‌گراند SVG
          Positioned.fill(
            child: Image.asset(
              'assets/images/SplashPage.png',
              fit: BoxFit.cover,
            ),
          ),

          /// ✅ محتوای وسط دقیقاً طبق فیگما
          Positioned(
            top: 346,
            left: 0,
            right: 0,
            child: FadeTransition(
              opacity: _fade,
              child: ScaleTransition(
                scale: _scale,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    /// ✅ کاراکتر SVG با سایز دقیق 122x122
                    SizedBox(
                      width: 122,
                      height: 122,
                      child: SvgPicture.asset(
                        'assets/svg/Group.svg',
                        fit: BoxFit.contain,
                      ),
                    ),

                    const SizedBox(height: 16),

                    /// ✅ عنوان Linguua با فونت Nunito
                    const Text(
                      'Linguua',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 42,
                        fontWeight: FontWeight.w700,
                        color: Colors.white,
                      ),
                    ),

                  // Tagline
                  Text(
                    'Make language learning feel like a game!',
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
