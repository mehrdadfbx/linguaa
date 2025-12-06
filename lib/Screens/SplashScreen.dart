import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _opacity = 1.0;

  @override
  void initState() {
    super.initState();

    // شروع انیمیشن fade out پس از 2 ثانیه
    Future.delayed(const Duration(milliseconds: 7000), () {
      if (mounted) {
        setState(() {
          _opacity = 0.0;
        });

        // پس از اتمام انیمیشن، به صفحه Home بروید
        Future.delayed(const Duration(milliseconds: 500), () {
          if (mounted) {
            Navigator.pushReplacementNamed(context, '/home');
          }
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: AnimatedOpacity(
        opacity: _opacity,
        duration: const Duration(milliseconds: 500),
        child: Stack(
          children: [
            // Background SVG
            Positioned.fill(
              child: SvgPicture.asset(
                'assets/SVG/SplashPage.svg',
                fit: BoxFit.fill,
              ),
            ),

            // Central Pattern SVG
            Positioned.fill(
              child: Center(
                child: SvgPicture.asset(
                  'assets/SVG/Group.svg',
                  width: 122,
                  height: 122,
                ),
              ),
            ),

            // Text Content
            Positioned.fill(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const SizedBox(height: 250),
                  // Logo with Nunito Black
                  Text(
                    'Lingua',
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w900,
                      fontSize: 56,
                      color: Colors.white,
                    ),
                  ),

                  // Tagline
                  Text(
                    'Make language learning feel like a game!',
                    textAlign: TextAlign.center,
                    style: TextStyle(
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
