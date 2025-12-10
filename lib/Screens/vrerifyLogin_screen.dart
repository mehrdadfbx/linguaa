import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/constants/app_colors.dart';

class VerifyLoginScreen extends StatefulWidget {
  const VerifyLoginScreen({super.key});

  @override
  State<VerifyLoginScreen> createState() => _VerifyLoginScreenState();
}

class _VerifyLoginScreenState extends State<VerifyLoginScreen>
    with SingleTickerProviderStateMixin {
  final List<TextEditingController> _digitControllers = List.generate(
    4,
    (_) => TextEditingController(),
  );
  final List<FocusNode> _digitFocusNodes = List.generate(4, (_) => FocusNode());
  bool _hasInput = false;

  late AnimationController _animController;
  late Animation<double> _fade;
  late Animation<double> _scale;
  late Animation<Offset> _slide;

  // Timer variables
  late Timer _timer;
  int _secondsRemaining = 120; // 2 minutes = 120 seconds

  final double s = 0.90;

  @override
  void initState() {
    super.initState();

    // Initialize digit controllers listeners
    for (int i = 0; i < 4; i++) {
      _digitControllers[i].addListener(() {
        _updateInputStatus();
        if (_digitControllers[i].text.isNotEmpty && i < 3) {
          FocusScope.of(context).requestFocus(_digitFocusNodes[i + 1]);
        }
      });
    }

    // Start countdown timer
    _startTimer();

    _animController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1900),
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

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() {
          _secondsRemaining--;
        });
      } else {
        timer.cancel();
      }
    });
  }

  void _updateInputStatus() {
    bool allFilled = true;
    for (var controller in _digitControllers) {
      if (controller.text.isEmpty) {
        allFilled = false;
        break;
      }
    }

    if (allFilled != _hasInput) {
      setState(() => _hasInput = allFilled);
    }
  }

  void _verifyCode() {
    String code = '';
    for (var controller in _digitControllers) {
      code += controller.text;
    }
    print('Verification code: $code');
    // TODO: Add your verification logic here
  }

  void _resendCode() {
    // Reset timer
    setState(() {
      _secondsRemaining = 120;
    });
    _timer.cancel();
    _startTimer();

    // Clear all inputs
    for (var controller in _digitControllers) {
      controller.clear();
    }
    setState(() => _hasInput = false);
    FocusScope.of(context).requestFocus(_digitFocusNodes[0]);

    // TODO: Add resend code logic here
    print('Resending verification code...');
  }

  String _formatTime() {
    int minutes = _secondsRemaining ~/ 60;
    int seconds = _secondsRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    for (var controller in _digitControllers) {
      controller.dispose();
    }
    for (var focusNode in _digitFocusNodes) {
      focusNode.dispose();
    }
    _animController.dispose();
    _timer.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    final double horizontalPadding = size.width * 0.08 * s;
    final double fieldHeight = 68.0 * s;
    final double headerHeight = size.height * 0.6 * s;
    final double digitWidth = (size.width - 2 * horizontalPadding - 40) / 4;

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
                              'Enter verification code\nsent to your phone',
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
                          // ✅ 4-Digit Input Fields
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(4, (index) {
                              return SizedBox(
                                width: digitWidth,
                                height: fieldHeight,
                                child: Container(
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
                                      controller: _digitControllers[index],
                                      focusNode: _digitFocusNodes[index],
                                      keyboardType: TextInputType.number,
                                      textAlign: TextAlign.center,
                                      maxLength: 1,
                                      style: TextStyle(
                                        fontSize: 24 * s,
                                        fontWeight: FontWeight.bold,
                                      ),
                                      decoration: InputDecoration(
                                        counterText: '',
                                        border: InputBorder.none,
                                        hintText: '0',
                                        hintStyle: TextStyle(
                                          fontSize: 24 * s,
                                          fontWeight: FontWeight.bold,
                                          color: AppColors.neutral300,
                                        ),
                                      ),
                                      onChanged: (value) {
                                        if (value.isNotEmpty && index < 3) {
                                          FocusScope.of(context).requestFocus(
                                            _digitFocusNodes[index + 1],
                                          );
                                        }
                                        if (value.isEmpty && index > 0) {
                                          FocusScope.of(context).requestFocus(
                                            _digitFocusNodes[index - 1],
                                          );
                                        }
                                      },
                                    ),
                                  ),
                                ),
                              );
                            }),
                          ),

                          SizedBox(height: size.height * 0.04 * s),

                          // ✅ Verify Button with Animation
                          GestureDetector(
                            onTap: _hasInput ? _verifyCode : null,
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

                          SizedBox(height: size.height * 0.03 * s),

                          // ✅ Countdown Timer
                          Container(
                            height: 40,
                            child: Center(
                              child: _secondsRemaining > 0
                                  ? RichText(
                                      text: TextSpan(
                                        style: TextStyle(
                                          fontSize: 14 * s,
                                          color: AppColors.neutral400,
                                        ),
                                        children: [
                                          const TextSpan(
                                            text: 'Resend code in ',
                                          ),
                                          TextSpan(
                                            text: _formatTime(),
                                            style: TextStyle(
                                              fontWeight: FontWeight.bold,
                                              color: AppColors.neutral500,
                                            ),
                                          ),
                                        ],
                                      ),
                                    )
                                  : GestureDetector(
                                      onTap: _resendCode,
                                      child: Text(
                                        'Resend Code',
                                        style: TextStyle(
                                          fontSize: 16 * s,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.blue,
                                          decoration: TextDecoration.underline,
                                        ),
                                      ),
                                    ),
                            ),
                          ),

                          SizedBox(height: size.height * 0.08 * s),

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
