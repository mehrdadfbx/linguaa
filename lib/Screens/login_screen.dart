// ignore_for_file: use_build_context_synchronously

import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/Screens/vrerifyLogin_screen.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/services/api_service.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen>
    with SingleTickerProviderStateMixin {
  final TextEditingController _phoneController = TextEditingController();
  bool _hasInput = false;

  final ApiService _apiService = ApiService();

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

  // ------------------------- API CALL ----------------------------
  Future<void> _handleSendOTP() async {
    final phone = _phoneController.text.trim();

    if (phone.isEmpty) return;

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final result = await _apiService.sendOTP(phone);

    Navigator.pop(context);

    if (result['success'] == true) {
      Navigator.push(
        context,
        MaterialPageRoute(
          builder: (_) =>
              VerifyLoginScreen(phone: phone, otpData: result['data']),
        ),
      );
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text(result['message']), backgroundColor: Colors.red),
      );
    }
  }

  // -----------------------------------------------------------------

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final double horizontalPadding = size.width * 0.08 * s;
    final double fieldHeight = 68.0 * s;
    final double headerHeight = size.height * 0.6 * s;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: headerHeight,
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
                        width: size.width * 1.1,
                        height: headerHeight * 1.1,
                        fit: BoxFit.cover,
                      ),
                      Positioned(
                        top: size.height * 0.15 * s,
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

          Positioned.fill(
            child: FadeTransition(
              opacity: _contentFade,
              child: SlideTransition(
                position: _contentSlide,
                child: Column(
                  children: [
                    SizedBox(height: headerHeight - fieldHeight / 2),
                    Expanded(
                      child: Container(
                        padding: EdgeInsets.symmetric(
                          horizontal: horizontalPadding,
                        ),
                        child: SingleChildScrollView(
                          physics: const NeverScrollableScrollPhysics(),
                          child: Column(
                            children: [
                              Container(
                                height: fieldHeight,
                                decoration: BoxDecoration(
                                  color: AppColors.neutral0,
                                  borderRadius: BorderRadius.circular(16 * s),
                                  boxShadow: [
                                    BoxShadow(
                                      color: Colors.black.withOpacity(0.15),
                                      blurRadius: 25 * s,
                                      offset: const Offset(0, 12),
                                    ),
                                  ],
                                ),
                                child: Center(
                                  child: TextField(
                                    controller: _phoneController,
                                    keyboardType: TextInputType.phone,
                                    textAlign: TextAlign.center,
                                    decoration: const InputDecoration(
                                      hintText: 'Phone number',
                                      border: InputBorder.none,
                                    ),
                                  ),
                                ),
                              ),
                              SizedBox(height: size.height * 0.028 * s),

                              GestureDetector(
                                onTap: _hasInput ? _handleSendOTP : null,
                                child: AnimatedSwitcher(
                                  duration: const Duration(milliseconds: 400),
                                  switchInCurve: Curves.easeOut,
                                  switchOutCurve: Curves.easeIn,
                                  transitionBuilder: (child, animation) {
                                    return FadeTransition(
                                      opacity: animation,
                                      child: child,
                                    );
                                  },
                                  child: SvgPicture.asset(
                                    _hasInput
                                        ? 'assets/SVG/getCodeButton.svg'
                                        : 'assets/SVG/offGetCodeButton.svg',
                                    key: ValueKey<bool>(_hasInput),
                                    height: size.height * 0.065 * s,
                                  ),
                                ),
                              ),

                              SizedBox(height: size.height * 0.028 * s),

                              Row(
                                children: const [
                                  Expanded(
                                    child: Divider(
                                      color: AppColors.neutral200,
                                      thickness: 1.2,
                                    ),
                                  ),
                                  Padding(
                                    padding: EdgeInsets.symmetric(
                                      horizontal: 16,
                                    ),
                                    child: Text(
                                      'or',
                                      style: TextStyle(
                                        color: AppColors.neutral300,
                                        fontSize: 15,
                                      ),
                                    ),
                                  ),
                                  Expanded(
                                    child: Divider(
                                      color: AppColors.neutral200,
                                      thickness: 1.2,
                                    ),
                                  ),
                                ],
                              ),

                              SizedBox(height: size.height * 0.028 * s),

                              SizedBox(
                                width: double.infinity,
                                child: OutlinedButton(
                                  onPressed: () {},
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
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      SvgPicture.asset(
                                        'assets/SVG/google.svg',
                                        height: 26 * s,
                                      ),
                                      SizedBox(width: size.width * 0.03 * s),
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

                              SizedBox(height: size.height * 0.05 * s),

                              const Text(
                                "By continuing, you agree to Lingua’s Terms of Service.",
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  fontSize: 12.5,
                                  color: AppColors.neutral400,
                                  fontWeight: FontWeight.w500,
                                ),
                              ),

                              SizedBox(height: size.height * 0.08 * s),
                            ],
                          ),
                        ),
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
