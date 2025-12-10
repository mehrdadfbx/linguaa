import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/Screens/vrerifyLogin_screen.dart';
import 'package:lingua/constants/app_colors.dart';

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
  late Animation<double> _fade;
  late Animation<double> _scale;
  late Animation<Offset> _slide;

  final double s = 0.90; // ✅ ۱۰٪ کوچیک‌تر از طراحی اولیه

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
      duration: const Duration(milliseconds: 3000), // ✅ یک ثانیه بیشتر
    )..forward();

    _fade = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _animController, curve: Curves.easeOut));

    _scale = Tween<double>(begin: 0.8, end: 1).animate(
      CurvedAnimation(parent: _animController, curve: Curves.elasticOut),
    );

    _slide = Tween<Offset>(begin: const Offset(0, 0.35), end: Offset.zero)
        .animate(
          CurvedAnimation(parent: _animController, curve: Curves.easeOutCubic),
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
    final double fieldHeight = 68.0 * s;
    final double headerHeight = size.height * 0.6 * s;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Stack(
        children: [
          // ✅ HEADER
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
                  width: size.width * 1.1,
                  height: headerHeight * 1.1,
                  fit: BoxFit.cover,
                ),

                Positioned(
                  top: size.height * 0.15 * s,
                  child: SlideTransition(
                    position: _slide,
                    child: FadeTransition(
                      opacity: _fade,
                      child: ScaleTransition(
                        scale: _scale,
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
                              'Make language learning feel like a\ngame!',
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
                    ),
                  ),
                ),
              ],
            ),
          ),

          // ✅ FORM CONTENT
          Positioned.fill(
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
                          // ✅ Phone Field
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
                                  hintText: 'Input Your Phone',
                                  border: InputBorder.none,
                                ),
                              ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.028 * s),

                          // ✅ Get Code Button with Animation
                          GestureDetector(
                            onTap: _hasInput
                                ? () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) =>
                                            const VerifyLoginScreen(),
                                      ),
                                    );
                                  }
                                : null,
                            child: AnimatedSwitcher(
                              duration: const Duration(milliseconds: 550),
                              switchInCurve: Curves.elasticOut,
                              switchOutCurve: Curves.easeInBack,
                              transitionBuilder: (child, animation) {
                                return FadeTransition(
                                  opacity: animation,
                                  child: ScaleTransition(
                                    scale: Tween<double>(
                                      begin: 0.7,
                                      end: 1,
                                    ).animate(animation),
                                    child: child,
                                  ),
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

                          // ✅ OR
                          Row(
                            children: const [
                              Expanded(
                                child: Divider(
                                  color: AppColors.neutral200,
                                  thickness: 1.2,
                                ),
                              ),
                              Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16),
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

                          // ✅ GOOGLE BUTTON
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
                                  borderRadius: BorderRadius.circular(12 * s),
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

                          SizedBox(height: size.height * 0.05 * s),

                          // ✅ FOOTER TEXT
                          const Text(
                            "By entering, you accept Lingua's terms.",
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
        ],
      ),
    );
  }
}
