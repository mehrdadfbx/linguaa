import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/Screens/login_screen.dart';
import 'package:lingua/constants/app_colors.dart';

class WelcomeScreen extends StatefulWidget {
  const WelcomeScreen({super.key});

  @override
  State<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends State<WelcomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;
  late Animation<Offset> _slideAnimation;
  late Animation<double> _fadeAnimation;
  late Animation<double> _scaleAnimation;
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(
        milliseconds: 2500,
      ), // افزایش زمان برای نرم‌تر شدن
      vsync: this,
    );

    // انیمیشن اسلاید نرم‌تر
    _slideAnimation =
        Tween<Offset>(
          begin: const Offset(0, 0.5), // تغییر نقطه شروع
          end: Offset.zero,
        ).animate(
          CurvedAnimation(
            parent: _controller,
            curve: Curves.easeOutQuint, // استفاده از منحنی نرم‌تر
          ),
        );

    // انیمیشن محو شدن
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(0.0, 0.6, curve: Curves.easeInOut), // فیدینگ آرام
      ),
    );

    // انیمیشن اسکیل
    _scaleAnimation = Tween<double>(begin: 0.8, end: 1.0).animate(
      CurvedAnimation(
        parent: _controller,
        curve: const Interval(
          0.2,
          0.8,
          curve: Curves.elasticOut,
        ), // اسکیل ارتجاعی
      ),
    );

    // انیمیشن تکان دادن نرم‌تر
    _shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(
            tween: Tween<double>(
              begin: 0.0,
              end: -2.0,
            ).chain(CurveTween(curve: Curves.easeInOutSine)),
            weight: 1,
          ),
          TweenSequenceItem(
            tween: Tween<double>(
              begin: -2.0,
              end: 3.0,
            ).chain(CurveTween(curve: Curves.easeInOutSine)),
            weight: 2,
          ),
          TweenSequenceItem(
            tween: Tween<double>(
              begin: 3.0,
              end: -1.5,
            ).chain(CurveTween(curve: Curves.easeInOutSine)),
            weight: 2,
          ),
          TweenSequenceItem(
            tween: Tween<double>(
              begin: -1.5,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeInOutSine)),
            weight: 1,
          ),
        ]).animate(
          CurvedAnimation(
            parent: _controller,
            curve: const Interval(0.4, 1.0, curve: Curves.easeInOut),
          ),
        );

    // تأخیر کوچک قبل از شروع انیمیشن
    Future.delayed(const Duration(milliseconds: 200), () {
      _controller.forward();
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
      backgroundColor: AppColors.bg,
      body: LayoutBuilder(
        builder: (context, constraints) {
          final isSmallScreen = constraints.maxHeight < 680;
          final isLargeScreen = constraints.maxHeight > 800;

          return AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              return SlideTransition(
                position: _slideAnimation,
                child: FadeTransition(
                  opacity: _fadeAnimation,
                  child: Stack(
                    children: [
                      // Background
                      Container(color: AppColors.bg),

                      // Header Background با انیمیشن اسکیل
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: ScaleTransition(
                          scale: _scaleAnimation,
                          child: SvgPicture.asset(
                            "assets/SVG/WelcomHeader.svg",
                            width: constraints.maxWidth,
                            fit: BoxFit.fitWidth,
                          ),
                        ),
                      ),

                      // Smile Group with Enhanced Animation
                      Positioned(
                        top:
                            constraints.maxHeight *
                            (isSmallScreen ? 0.22 : 0.25),
                        left: constraints.maxWidth * 0.23,
                        child: Transform.translate(
                          offset: Offset(_shakeAnimation.value, 0),
                          child: ScaleTransition(
                            scale: _scaleAnimation,
                            child: SvgPicture.asset(
                              "assets/SVG/SmileGroup.svg",
                              width: constraints.maxWidth * 0.55,
                            ),
                          ),
                        ),
                      ),

                      // Right Grass با انیمیشن فید
                      Positioned(
                        top:
                            constraints.maxHeight *
                            (isSmallScreen ? 0.25 : 0.28),
                        left: 0,
                        child: FadeTransition(
                          opacity: CurvedAnimation(
                            parent: _controller,
                            curve: const Interval(
                              0.3,
                              0.7,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: SvgPicture.asset(
                            "assets/SVG/rightgrass.svg",
                            width: constraints.maxWidth * 0.45,
                          ),
                        ),
                      ),

                      // Left Grass با انیمیشن فید
                      Positioned(
                        top:
                            constraints.maxHeight *
                            (isSmallScreen ? 0.28 : 0.32),
                        right: 0,
                        child: FadeTransition(
                          opacity: CurvedAnimation(
                            parent: _controller,
                            curve: const Interval(
                              0.4,
                              0.8,
                              curve: Curves.easeIn,
                            ),
                          ),
                          child: SvgPicture.asset(
                            "assets/SVG/leftgrass.svg",
                            width: constraints.maxWidth * 0.50,
                          ),
                        ),
                      ),

                      // Curved Shape Overlay
                      Positioned(
                        top: isSmallScreen ? 0 : 35,
                        bottom: 0,
                        left: 0,
                        right: 0,
                        child: FadeTransition(
                          opacity: CurvedAnimation(
                            parent: _controller,
                            curve: const Interval(
                              0.5,
                              0.9,
                              curve: Curves.easeInOut,
                            ),
                          ),
                          child: SvgPicture.asset(
                            "assets/SVG/WelcomeEli.svg",
                            width: constraints.maxWidth,
                            height: 30,
                            fit: BoxFit.contain,
                          ),
                        ),
                      ),

                      // Content Area با انیمیشن اسلاید و فید
                      Positioned(
                        bottom:
                            constraints.maxHeight *
                            (isSmallScreen
                                ? 0.12
                                : (isLargeScreen ? 0.15 : 0.13)),
                        left: 0,
                        right: 0,
                        child: FadeTransition(
                          opacity: CurvedAnimation(
                            parent: _controller,
                            curve: const Interval(
                              0.6,
                              1.0,
                              curve: Curves.easeOut,
                            ),
                          ),
                          child: SlideTransition(
                            position:
                                Tween<Offset>(
                                  begin: const Offset(0, 0.3),
                                  end: Offset.zero,
                                ).animate(
                                  CurvedAnimation(
                                    parent: _controller,
                                    curve: const Interval(
                                      0.6,
                                      1.0,
                                      curve: Curves.easeOut,
                                    ),
                                  ),
                                ),
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: constraints.maxWidth * 0.05,
                              ),
                              child: Column(
                                mainAxisSize: MainAxisSize.min,
                                children: [
                                  SizedBox(
                                    height: constraints.maxHeight * 0.07,
                                  ),
                                  Text(
                                    "Welcome to Lingua!",
                                    textAlign: TextAlign.center,
                                    style: TextStyle(
                                      fontSize: _getResponsiveFontSize(
                                        constraints,
                                      ),
                                      fontFamily: 'Nunito',
                                      fontWeight: FontWeight.w900,
                                      color: AppColors.neutral500,
                                    ),
                                  ),
                                  SizedBox(
                                    height: constraints.maxHeight * 0.015,
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: constraints.maxWidth * 0.08,
                                    ),
                                    child: Text(
                                      "Glad you're here! Let's make learning languages fun, easy, and full of little 'aha!' moments together.",
                                      textAlign: TextAlign.center,
                                      style: TextStyle(
                                        fontFamily: 'Nunito',
                                        fontWeight: FontWeight.w300,
                                        color: AppColors.neutral400,
                                        height: 1.5,
                                        fontSize:
                                            _getResponsiveFontSize(
                                              constraints,
                                            ) *
                                            0.7,
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: constraints.maxHeight * 0.025,
                                  ),
                                  GestureDetector(
                                    onTap: () {
                                      // انیمیشن خروج نرم
                                      _controller.reverse().then((_) {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) =>
                                                const LoginScreen(),
                                          ),
                                        );
                                      });
                                    },
                                    child: ScaleTransition(
                                      scale:
                                          Tween<double>(
                                            begin: 0.95,
                                            end: 1.0,
                                          ).animate(
                                            CurvedAnimation(
                                              parent: _controller,
                                              curve: const Interval(
                                                0.7,
                                                1.0,
                                                curve: Curves.elasticOut,
                                              ),
                                            ),
                                          ),
                                      child: SvgPicture.asset(
                                        "assets/SVG/LetsButton.svg",
                                        width:
                                            constraints.maxWidth *
                                            (isSmallScreen ? 0.6 : 0.55),
                                      ),
                                    ),
                                  ),
                                  SizedBox(
                                    height: MediaQuery.of(
                                      context,
                                    ).padding.bottom,
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }

  double _getResponsiveFontSize(BoxConstraints constraints) {
    final double height = constraints.maxHeight;

    if (height < 680) {
      return 22.0;
    } else if (height < 800) {
      return 26.0;
    } else {
      return 28.0;
    }
  }
}
