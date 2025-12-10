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
  late Animation<double> _shakeAnimation;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      duration: const Duration(milliseconds: 2000),
      vsync: this,
    );

    _slideAnimation = Tween<Offset>(
      begin: const Offset(0, 1),
      end: Offset.zero,
    ).animate(CurvedAnimation(parent: _controller, curve: Curves.easeOut));

    _shakeAnimation =
        TweenSequence<double>([
          TweenSequenceItem(
            tween: Tween(
              begin: 5.0,
              end: -5.0,
            ).chain(CurveTween(curve: Curves.easeInOut)),
            weight: 1,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: -10.0,
              end: 5.0,
            ).chain(CurveTween(curve: Curves.easeInOut)),
            weight: 3,
          ),
          TweenSequenceItem(
            tween: Tween(
              begin: 5.0,
              end: 0.0,
            ).chain(CurveTween(curve: Curves.easeInOut)),
            weight: 1,
          ),
        ]).animate(
          CurvedAnimation(parent: _controller, curve: const Interval(0.4, 1.0)),
        );

    WidgetsBinding.instance.addPostFrameCallback((_) {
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

          return SlideTransition(
            position: _slideAnimation,
            child: Stack(
              children: [
                // Background
                Container(color: AppColors.bg),

                // Header Background
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: SvgPicture.asset(
                    "assets/SVG/WelcomHeader.svg",
                    width: constraints.maxWidth,
                    fit: BoxFit.fitWidth,
                  ),
                ),
                // Smile Group with Animation
                Positioned(
                  top: constraints.maxHeight * (isSmallScreen ? 0.22 : 0.25),
                  left: constraints.maxWidth * 0.23,
                  child: AnimatedBuilder(
                    animation: _shakeAnimation,
                    builder: (context, child) {
                      return Transform.translate(
                        offset: Offset(_shakeAnimation.value, 0),
                        child: SvgPicture.asset(
                          "assets/SVG/SmileGroup.svg",
                          width: constraints.maxWidth * 0.55,
                        ),
                      );
                    },
                  ),
                ),
                // Right Grass
                Positioned(
                  top: constraints.maxHeight * (isSmallScreen ? 0.25 : 0.28),
                  left: 0,
                  child: SvgPicture.asset(
                    "assets/SVG/rightgrass.svg",
                    width: constraints.maxWidth * 0.45,
                  ),
                ),

                // Left Grass
                Positioned(
                  top: constraints.maxHeight * (isSmallScreen ? 0.28 : 0.32),
                  right: 0,
                  child: SvgPicture.asset(
                    "assets/SVG/leftgrass.svg",
                    width: constraints.maxWidth * 0.50,
                  ),
                ),

                // Curved Shape Overlay
                Positioned(
                  top: isSmallScreen ? 0 : 35,
                  bottom: 0,
                  left: 0,
                  right: 0,
                  child: SvgPicture.asset(
                    "assets/SVG/WelcomeEli.svg",
                    width: constraints.maxWidth,
                    height: 30,
                    fit: BoxFit.contain,
                  ),
                ),

                // Content Area
                Positioned(
                  bottom:
                      constraints.maxHeight *
                      (isSmallScreen ? 0.12 : (isLargeScreen ? 0.15 : 0.13)),
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: constraints.maxWidth * 0.05,
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        SizedBox(height: constraints.maxHeight * 0.07),
                        Text(
                          "Welcome to Lingua!",
                          textAlign: TextAlign.center,
                          style: TextStyle(
                            fontSize: _getResponsiveFontSize(constraints),
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w900,
                            color: AppColors.neutral500,
                          ),
                        ),
                        SizedBox(height: constraints.maxHeight * 0.015),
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
                                  _getResponsiveFontSize(constraints) * 0.7,
                            ),
                          ),
                        ),
                        SizedBox(height: constraints.maxHeight * 0.025),
                        GestureDetector(
                          onTap: () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) => const LoginScreen(),
                              ),
                            );
                          },
                          child: SvgPicture.asset(
                            "assets/SVG/LetsButton.svg",
                            width:
                                constraints.maxWidth *
                                (isSmallScreen ? 0.6 : 0.55),
                          ),
                        ),
                        // Add some bottom padding for safe area
                        SizedBox(height: MediaQuery.of(context).padding.bottom),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  double _getResponsiveFontSize(BoxConstraints constraints) {
    final double height = constraints.maxHeight;

    if (height < 680) {
      return 22.0; // برای گوشی‌های کوچک
    } else if (height < 800) {
      return 26.0; // برای گوشی‌های متوسط
    } else {
      return 28.0; // برای گوشی‌های بزرگ
    }
  }
}
