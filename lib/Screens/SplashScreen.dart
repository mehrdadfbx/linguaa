import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  late Animation<double> _scaleGroup;
  late Animation<double> _rotateGroup;

  late Animation<double> _fadeText;
  late Animation<double> _scaleText;
  late Animation<Offset> _slideText;

  late Animation<Offset> _slideLeftCloud;
  late Animation<Offset> _slideRightCloud;

  double _pageOpacity = 1.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 5000),
      vsync: this,
    )..forward();

    _scaleGroup = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.8, curve: Curves.elasticOut),
      ),
    );

    _rotateGroup = Tween<double>(begin: 0.0, end: 2 * 3.14159).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.7, curve: Curves.easeOutBack),
      ),
    );

    _fadeText = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 0.85, curve: Curves.easeOut),
      ),
    );

    _scaleText = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.5, 0.9, curve: Curves.elasticOut),
      ),
    );

    _slideText = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.5, 0.9, curve: Curves.easeOutCubic),
          ),
        );

    _slideLeftCloud =
        Tween<Offset>(begin: const Offset(-0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
          ),
        );

    _slideRightCloud =
        Tween<Offset>(begin: const Offset(0.5, 0), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.0, 0.5, curve: Curves.easeOut),
          ),
        );

    // ---------------------- Login Check -------------------------
    Future.delayed(const Duration(milliseconds: 7000), () async {
      if (!mounted) return;

      setState(() => _pageOpacity = 0.0);

      await Future.delayed(const Duration(milliseconds: 6));

      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString('auth_token');

      if (!mounted) return;

      if (token != null && token.isNotEmpty) {
        Navigator.pushReplacementNamed(context, '/home');
      } else {
        Navigator.pushReplacementNamed(context, '/login');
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
    return AnimatedOpacity(
      opacity: _pageOpacity,
      duration: const Duration(milliseconds: 400),
      child: Scaffold(
        backgroundColor: const Color(0xFFF5F7FB),
        body: Stack(
          children: [
            Positioned.fill(
              child: SvgPicture.asset(
                "assets/svg/main_bg.svg",
                fit: BoxFit.cover,
              ),
            ),

            /// Clouds
            SlideTransition(
              position: _slideLeftCloud,
              child: Align(
                alignment: Alignment.centerLeft,
                child: SvgPicture.asset(
                  "assets/svg/cloud_left.svg",
                  width: 140,
                ),
              ),
            ),
            SlideTransition(
              position: _slideRightCloud,
              child: Align(
                alignment: Alignment.centerRight,
                child: SvgPicture.asset(
                  "assets/svg/cloud_right.svg",
                  width: 140,
                ),
              ),
            ),

            /// Logo animated group
            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) {
                  return Transform.scale(
                    scale: _scaleGroup.value,
                    child: Transform.rotate(
                      angle: _rotateGroup.value,
                      child: child,
                    ),
                  );
                },
                child: SvgPicture.asset("assets/svg/logo.svg", width: 150),
              ),
            ),

            /// Brand text
            Positioned(
              bottom: 120,
              left: 0,
              right: 0,
              child: SlideTransition(
                position: _slideText,
                child: FadeTransition(
                  opacity: _fadeText,
                  child: ScaleTransition(
                    scale: _scaleText,
                    child: const Text(
                      "Linguaa",
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 38,
                        fontWeight: FontWeight.bold,
                        color: Color(0xFF2A2D3E),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
