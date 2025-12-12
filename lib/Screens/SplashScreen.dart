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

  late Animation<double> _scaleGroup;
  late Animation<double> _rotateGroup;
  late Animation<double> _fadeText;
  late Animation<double> _scaleText;
  late Animation<Offset> _slideText;

  late Animation<Offset> _slideLeftCloud;
  late Animation<Offset> _slideRightCloud;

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

    _startNavigation();
  }

  Future<void> _startNavigation() async {
    final prefs = await SharedPreferences.getInstance();
    final savedToken = prefs.getString('token');

    await Future.delayed(const Duration(milliseconds: 7000));

    if (!mounted) return;

    setState(() => _pageOpacity = 0.0);

    await Future.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    if (savedToken != null && savedToken.isNotEmpty) {
      Navigator.pushReplacementNamed(context, '/home');
    } else {
      Navigator.pushReplacementNamed(context, '/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: AnimatedOpacity(
        opacity: _pageOpacity,
        duration: const Duration(milliseconds: 300),
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset('assets/images/SplashPage.png', fit: BoxFit.fill),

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

            Center(
              child: AnimatedBuilder(
                animation: _controller,
                builder: (context, child) => Transform.scale(
                  scale: _scaleGroup.value,
                  child: Transform.rotate(
                    angle: _rotateGroup.value,
                    child: child,
                  ),
                ),
                child: SvgPicture.asset(
                  'assets/SVG/Group.svg',
                  width: 122,
                  height: 122,
                ),
              ),
            ),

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
                        curve: Interval(0.7, 1.0, curve: Curves.easeOut),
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
    );
  }
}
