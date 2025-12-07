import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/constants/app_colors.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final TextEditingController _phoneController = TextEditingController();
  bool _hasInput = false;

  @override
  void initState() {
    super.initState();
    _phoneController.addListener(() {
      final hasText = _phoneController.text.trim().isNotEmpty;
      if (hasText != _hasInput) {
        setState(() => _hasInput = hasText);
      }
    });
  }

  @override
  void dispose() {
    _phoneController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final double horizontalPadding = size.width * 0.08;

    // ارتفاع فیلد
    final double fieldHeight = 68.0;
    final double headerHeight = size.height * 0.6;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // ───────────── هدر در لایه ۰ (پس‌زمینه) ─────────────
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: headerHeight,
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset(
                  'assets/SVG/loginHeader.svg',
                  width: size.width,
                  height: headerHeight,
                  fit: BoxFit.cover,
                ),
                Positioned(
                  top: size.height * 0.15,
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      SvgPicture.asset(
                        'assets/SVG/Group.svg',
                        height: size.height * 0.15,
                        width: size.height * 0.15,
                      ),
                      const SizedBox(height: 16),
                      Text(
                        'Lingua',
                        style: TextStyle(
                          fontFamily: 'Nunito',
                          fontWeight: FontWeight.w900,
                          fontSize: size.width * 0.15,
                          color: Colors.white,
                          height: 1,
                        ),
                      ),
                      const SizedBox(height: 8),
                      Text(
                        'Make language learning feel like a\ngame!',
                        textAlign: TextAlign.center,
                        style: TextStyle(
                          fontSize: size.width * 0.044,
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

          // ───────────── کل محتوای فرم در لایه ۱ (یک لایه) ─────────────
          Positioned.fill(
            child: Column(
              children: [
                // فاصله تا جایگاه فیلد
                SizedBox(height: headerHeight - fieldHeight / 2),

                // محتوای فرم در یک Column
                Expanded(
                  child: Container(
                    color: Colors.transparent,
                    padding: EdgeInsets.symmetric(
                      horizontal: horizontalPadding,
                    ),
                    child: SingleChildScrollView(
                      physics: const NeverScrollableScrollPhysics(),
                      child: Column(
                        children: [
                          // ───── فیلد شماره تلفن ─────
                          Container(
                            height: fieldHeight,
                            decoration: BoxDecoration(
                              color: AppColors.neutral0,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  blurRadius: 25,
                                  offset: const Offset(0, 12),
                                ),
                              ],
                            ),
                            child: Center(
                              child: TextField(
                                controller: _phoneController,
                                keyboardType: TextInputType.phone,
                                textAlign: TextAlign.center,
                                style: const TextStyle(
                                  fontSize: 16,
                                  color: AppColors.neutral500,
                                  height: 1.3,
                                ),
                                decoration: const InputDecoration(
                                  hintText: 'Input Your Phone',
                                  hintStyle: TextStyle(
                                    fontSize: 16,
                                    color: AppColors.neutral400,
                                    fontWeight: FontWeight.w500,
                                  ),
                                  border: InputBorder.none,
                                  contentPadding: EdgeInsets.symmetric(
                                    horizontal: 20,
                                    vertical: 22,
                                  ),
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.028),

                          // ───── دکمه دریافت کد ─────
                          GestureDetector(
                            onTap: _hasInput ? () {} : null,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 300),
                              transitionBuilder: (child, animation) =>
                                  ScaleTransition(
                                    scale: animation,
                                    child: child,
                                  ),
                              child: SvgPicture.asset(
                                _hasInput
                                    ? 'assets/SVG/getCodeButton.svg'
                                    : 'assets/SVG/offGetCodeButton.svg',
                                key: ValueKey(_hasInput),
                                width: double.infinity,
                                height: size.height * 0.065,
                                fit: BoxFit.contain,
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.028),

                          // ───── جداکننده OR ─────
                          Row(
                            children: [
                              const Expanded(
                                child: Divider(
                                  color: AppColors.neutral200,
                                  thickness: 1.2,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(
                                  horizontal: size.width * 0.04,
                                ),
                                child: const Text(
                                  'or',
                                  style: TextStyle(
                                    color: AppColors.neutral300,
                                    fontSize: 15,
                                  ),
                                ),
                              ),
                              const Expanded(
                                child: Divider(
                                  color: AppColors.neutral200,
                                  thickness: 1.2,
                                ),
                              ),
                            ],
                          ),

                          SizedBox(height: size.height * 0.028),

                          // ───── دکمه گوگل ─────
                          SizedBox(
                            width: double.infinity,
                            child: OutlinedButton(
                              onPressed: () {},
                              style: OutlinedButton.styleFrom(
                                side: BorderSide(
                                  color: AppColors.neutral0,
                                  width: 1.8,
                                ),
                                backgroundColor: AppColors.neutral0,
                                padding: EdgeInsets.symmetric(
                                  vertical: size.height * 0.024,
                                ),
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(12),
                                ),
                              ),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  SvgPicture.asset(
                                    'assets/SVG/google.svg',
                                    height: 26,
                                  ),
                                  SizedBox(width: size.width * 0.03),
                                  const Text(
                                    'Continue With Google',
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

                          SizedBox(height: size.height * 0.05),

                          // ───── متن پایانی ─────
                          const Text(
                            "By entering, you accept Lingua's terms.",
                            textAlign: TextAlign.center,
                            style: TextStyle(
                              fontSize: 12.5,
                              color: AppColors.neutral400,
                              fontWeight: FontWeight.w500,
                            ),
                          ),

                          // فضای اضافی پایین
                          SizedBox(height: size.height * 0.08),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
