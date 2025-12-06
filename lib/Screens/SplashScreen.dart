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
  late Animation<double> _fade;
  late Animation<double> _scale;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 900),
    );

    _fade = CurvedAnimation(parent: _controller, curve: Curves.easeIn);

    _scale = Tween<double>(
      begin: 0.85,
      end: 1,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOutBack));

    _controller.forward();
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

                    const SizedBox(height: 10),

                    /// ✅ اسلوگان
                    const Text(
                      'Make language learning feel like a game!',
                      style: TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 14,
                        color: Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
