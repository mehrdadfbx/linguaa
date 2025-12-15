import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with SingleTickerProviderStateMixin {
  double _pageOpacity = 1.0;
  late AnimationController _controller;

  // متغیر برای کنترل skip
  bool _isSkipped = false;
  bool _isNavigating = false;

  late Animation<double> _scaleGroup;
  late Animation<double> _fadeGroup;
  late Animation<double> _fadeText;
  late Animation<double> _scaleText;
  late Animation<Offset> _slideText;

  late Animation<Offset> _slideLeftCloud;
  late Animation<Offset> _slideRightCloud;

  @override
  void initState() {
    super.initState();

    // تغییر زمان به 2.5 ثانیه (2500 میلی‌ثانیه)
    _controller = AnimationController(
      duration: const Duration(milliseconds: 2500),
      vsync: this,
    )..forward();

    // انیمیشن scale از صفر مطلق به سایز نرمال
    _scaleGroup = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.elasticOut),
      ),
    );

    // انیمیشن fade جداگانه برای Group
    _fadeGroup = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.3, curve: Curves.easeOut),
      ),
    );

    _fadeText = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.85, curve: Curves.easeOut),
      ),
    );

    _scaleText = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.4, 0.9, curve: Curves.elasticOut),
      ),
    );

    _slideText = Tween<Offset>(begin: const Offset(0, 0.4), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.4, 0.9, curve: Curves.easeOutCubic),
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

    _startNavigation();
  }

  Future<void> _startNavigation() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('token');

    // تغییر زمان انتظار به 2.5 ثانیه
    await Future.delayed(const Duration(milliseconds: 2500));

    if (!mounted || _isSkipped || _isNavigating) return;

    await _navigateToNextScreen(savedToken);
  }

  Future<void> _skipSplash() async {
    if (_isSkipped || _isNavigating) return;

    _isSkipped = true;
    await _navigateToNextScreen(null);
  }

  Future<void> _navigateToNextScreen(String? savedToken) async {
    _isNavigating = true;

    if (!mounted) return;

    // افکت fade out هنگام خروج
    setState(() => _pageOpacity = 0.0);

    await Future.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    // تصمیم‌گیری براساس token
    if (savedToken != null && savedToken.isNotEmpty) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: _skipSplash,
        behavior: HitTestBehavior.opaque,
        child: AnimatedOpacity(
          opacity: _pageOpacity,
          duration: const Duration(milliseconds: 300),
          child: Stack(
            fit: StackFit.expand,
            children: [
              Image.asset('assets/images/SplashPage.png', fit: BoxFit.fill),

              // ابر سمت چپ
              Positioned(
                left: 0,
                bottom: 0,
                child: SlideTransition(
                  position: _slideLeftCloud,
                  child: SvgPicture.asset(
                    'assets/SVG/leftclouds.svg',
                    width: 230,
                  ),
                ),
              ),

              // ابر سمت راست
              Positioned(
                right: 0,
                bottom: 0,
                child: SlideTransition(
                  position: _slideRightCloud,
                  child: SvgPicture.asset(
                    'assets/SVG/rightclouds.svg',
                    width: 270,
                  ),
                ),
              ),

              // Group Icon با انیمیشن scale و fade جداگانه
              Center(
                child: AnimatedBuilder(
                  animation: _controller,
                  builder: (context, child) => Transform.scale(
                    scale: _scaleGroup.value,
                    child: Opacity(opacity: _fadeGroup.value, child: child),
                  ),
                  child: SvgPicture.asset(
                    'assets/SVG/Group.svg',
                    width: 122,
                    height: 122,
                  ),
                ),
              ),

              // متن Lingua
              Align(
                alignment: Alignment.center,
                child: Padding(
                  padding: const EdgeInsets.only(top: 180),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      AnimatedBuilder(
                        animation: _controller,
                        builder: (context, child) => Transform.translate(
                          offset: Offset(0, _slideText.value.dy * 70),
                          child: Opacity(
                            opacity: _fadeText.value,
                            child: Transform.scale(
                              scale: _scaleText.value,
                              child: child,
                            ),
                          ),
                        ),
                        child: const Text(
                          'Lingua',
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w900,
                            fontSize: 56,
                            color: Colors.white,
                            shadows: [
                              Shadow(
                                offset: Offset(0, 3),
                                blurRadius: 10,
                                color: Colors.black38,
                              ),
                            ],
                          ),
                        ),
                      ),

                      const SizedBox(height: 28),

                      FadeTransition(
                        opacity: CurvedAnimation(
                          parent: _controller,
                          curve: const Interval(
                            0.7,
                            1.0,
                            curve: Curves.easeOut,
                          ),
                        ),
                        child: const Text(
                          'Make language learning feel like a game!',
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: 16,
                            color: Colors.white,
                            height: 1.5,
                          ),
                        ),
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
}
