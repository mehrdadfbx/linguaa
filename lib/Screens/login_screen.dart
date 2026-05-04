// ignore_for_file: use_build_context_synchronously

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:lingua/Screens/main_navigator.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/cubit/auth_cubit.dart'; // مسیر فایل cubit خود را بررسی کنید

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _phoneController = TextEditingController();
  bool _hasInput = false;

  late AnimationController _animController;
  Animation<double> _headerFade = AlwaysStoppedAnimation(1.0);
  Animation<double> _headerScale = AlwaysStoppedAnimation(1.0);
  Animation<Offset> _headerSlide = AlwaysStoppedAnimation(Offset.zero);
  Animation<double> _contentFade = AlwaysStoppedAnimation(1.0);
  Animation<Offset> _contentSlide = AlwaysStoppedAnimation(Offset.zero);

  final double s = 0.90;

  @override
  void initState() {
    super.initState();

    _phoneController.addListener(() {
      final hasText = _phoneController.text.trim().isNotEmpty;
      if (hasText != _hasInput) {
        setState(() => _hasInput = hasText);
      }
    });

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1200),
    );

    _initializeAnimations();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        _animController.forward();
      }
    });
  }

  void _initializeAnimations() {
    _headerFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutQuad),
      ),
    );

    _headerScale = Tween<double>(begin: 0.92, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.0, 0.5, curve: Curves.easeOutBack),
      ),
    );

    _headerSlide = Tween<Offset>(begin: const Offset(0, 0.05), end: Offset.zero)
        .animate(
          CurvedAnimation(
            parent: _animController,
            curve: const Interval(0.0, 0.5, curve: Curves.easeOutCubic),
          ),
        );

    _contentFade = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animController,
        curve: const Interval(0.3, 0.9, curve: Curves.easeInOut),
      ),
    );

    _contentSlide =
        Tween<Offset>(begin: const Offset(0, 0.02), end: Offset.zero).animate(
          CurvedAnimation(
            parent: _animController,
            curve: const Interval(0.3, 0.9, curve: Curves.easeOutQuad),
          ),
        );
  }

  @override
  void dispose() {
    _phoneController.dispose();
    _animController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final double horizontalPadding = size.width * 0.08 * s;
    final double headerHeight = size.height * 0.6 * s;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            // لاگین موفق - رفتن به صفحه اصلی
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (_) => const MainNavigator()),
            );
          } else if (state is AuthError) {
            // نمایش خطا به کاربر
            ScaffoldMessenger.of(
              context,
            ).showSnackBar(SnackBar(content: Text(state.message)));
          }
        },
        builder: (context, state) {
          // اگر در حال بارگذاری هستیم، یک اندیکاتور نشان بده
          if (state is AuthLoading) {
            return const Center(child: CircularProgressIndicator());
          }

          // بدنه اصلی (با تمام انیمیشن‌ها و محتوا)
          return Stack(
            children: [
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                height: headerHeight + size.height * 0.04,
                child: FadeTransition(
                  opacity: _headerFade,
                  child: ScaleTransition(
                    scale: _headerScale,
                    child: SlideTransition(
                      position: _headerSlide,
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          Image.asset(
                            'assets/images/LoginHeader.png',
                            width: size.width * 1,
                            height: headerHeight * 1.1,
                            fit: BoxFit.cover,
                          ),
                          Positioned(
                            top: size.height * 0.19,
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                SvgPicture.asset(
                                  'assets/SVG/Group.svg',
                                  height: size.height * 0.15 * s,
                                  width: size.height * 0.15 * s,
                                ),
                                const SizedBox(height: 16),
                                Text(
                                  'Lingua',
                                  style: TextStyle(
                                    fontFamily: 'Nunito',
                                    fontWeight: FontWeight.w900,
                                    fontSize: size.width * 0.15 * s,
                                    color: Colors.white,
                                    height: 1,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'Learning languages, made easier!',
                                  textAlign: TextAlign.center,
                                  style: TextStyle(
                                    fontSize: size.width * 0.044 * s,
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
                  ),
                ),
              ),

              // Main Content with buttons and terms
              Positioned.fill(
                child: FadeTransition(
                  opacity: _contentFade,
                  child: SlideTransition(
                    position: _contentSlide,
                    child: Column(
                      children: [
                        // Spacer to push content to bottom
                        SizedBox(height: headerHeight - 15),
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              // Buttons section
                              Container(
                                padding: EdgeInsets.symmetric(
                                  horizontal: horizontalPadding,
                                ),
                                child: Column(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    // Email Login Button
                                    SizedBox(height: size.height * 0.01),

                                    // Google Sign-In Button
                                    SizedBox(
                                      width: size.width * 0.71,
                                      child: OutlinedButton(
                                        onPressed: () {
                                          // فراخوانی متد ورود با گوگل از AuthCubit
                                          context
                                              .read<AuthCubit>()
                                              .signInWithGoogle();
                                        },
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                            color: AppColors.neutral0,
                                            width: 1.8,
                                          ),
                                          backgroundColor: AppColors.neutral0,
                                          padding: EdgeInsets.symmetric(
                                            vertical: size.height * 0.024 * s,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12 * s,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                              'assets/SVG/google.svg',
                                              height: 26 * s,
                                            ),
                                            SizedBox(
                                              width: size.width * 0.03 * s,
                                            ),
                                            const Text(
                                              'Continue with Google',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.neutral400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    const Text('or'),
                                    SizedBox(height: size.height * 0.01),
                                    SizedBox(
                                      width: size.width * 0.71,
                                      child: OutlinedButton(
                                        onPressed: () {
                                          Navigator.push(
                                            context,
                                            MaterialPageRoute(
                                              builder: (context) =>
                                                  const MainNavigator(),
                                            ),
                                          );
                                        },
                                        style: OutlinedButton.styleFrom(
                                          side: const BorderSide(
                                            color: AppColors.neutral0,
                                            width: 1.8,
                                          ),
                                          backgroundColor: AppColors.neutral0,
                                          padding: EdgeInsets.symmetric(
                                            vertical: size.height * 0.024 * s,
                                          ),
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(
                                              12,
                                            ),
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisAlignment:
                                              MainAxisAlignment.center,
                                          children: [
                                            SvgPicture.asset(
                                              'assets/SVG/apple.svg',
                                              height: 26 * s,
                                            ),
                                            SizedBox(width: size.width * 0.04),
                                            const Text(
                                              'Continue with Apple',
                                              style: TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.w600,
                                                color: AppColors.neutral400,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                    SizedBox(height: size.height * 0.15),
                                  ],
                                ),
                              ),

                              // Terms and Conditions Text
                              Container(
                                width: double.infinity,
                                padding: EdgeInsets.symmetric(
                                  horizontal: horizontalPadding,
                                  vertical: size.height * 0.03,
                                ),
                                decoration: BoxDecoration(
                                  color: AppColors.bg,
                                  border: Border(
                                    top: BorderSide(
                                      color: AppColors.neutral200,
                                      width: 1.0,
                                    ),
                                  ),
                                ),
                                child: RichText(
                                  textAlign: TextAlign.center,
                                  text: TextSpan(
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AppColors.neutral400,
                                      fontWeight: FontWeight.w500,
                                    ),
                                    children: [
                                      const TextSpan(
                                        text: 'By proceeding, I accept the ',
                                      ),
                                      TextSpan(
                                        text: 'Terms and Conditions (T&Cs)',
                                        style: const TextStyle(
                                          color: AppColors.neutral500,
                                          fontWeight: FontWeight.w600,
                                          decoration: TextDecoration.underline,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Uri.parse(
                                              'https://sites.google.com/view/termsandconditionslingua/home',
                                            );
                                          },
                                      ),
                                      const TextSpan(text: ' and the '),
                                      TextSpan(
                                        text: 'Privacy Policy',
                                        style: const TextStyle(
                                          fontWeight: FontWeight.w600,
                                          color: AppColors.neutral500,
                                          decoration: TextDecoration.underline,
                                        ),
                                        recognizer: TapGestureRecognizer()
                                          ..onTap = () {
                                            Uri.parse(
                                              'https://sites.google.com/view/privacypolicylingua/home',
                                            );
                                          },
                                      ),
                                      const TextSpan(text: '.'),
                                    ],
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          );
        },
      ),
    );
  }
}
