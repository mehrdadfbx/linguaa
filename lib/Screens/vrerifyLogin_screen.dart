// ignore_for_file: use_build_context_synchronously, avoid_print

import 'dart:async';
import 'dart:math' as math;
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/services/api_service.dart';

class VerifyLoginScreen extends StatefulWidget {
  final String phone;
  final Map<String, dynamic> otpData;

  const VerifyLoginScreen({
    super.key,
    required this.phone,
    required this.otpData,
  });

  @override
  State<VerifyLoginScreen> createState() => _VerifyLoginScreenState();
}

class _VerifyLoginScreenState extends State<VerifyLoginScreen>
    with TickerProviderStateMixin {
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

  late Timer _timer;
  int _secondsRemaining = 120;

  bool _hasError = false;
  late AnimationController _errorController;
  late Animation<double> _shakeAnimation;

  String _errorMessage = ''; // NEW

  final double s = 0.90;

  @override
  void initState() {
    super.initState();

    for (int i = 0; i < 4; i++) {
      _digitControllers[i].addListener(() {
        _updateInputStatus();
        if (_digitControllers[i].text.isNotEmpty && i < 3) {
          FocusScope.of(context).requestFocus(_digitFocusNodes[i + 1]);
        }
      });
    }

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

    _errorController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 700),
    );

    _shakeAnimation = Tween<double>(
      begin: 0,
      end: 1,
    ).animate(CurvedAnimation(parent: _errorController, curve: Curves.linear));
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_secondsRemaining > 0) {
        setState(() => _secondsRemaining--);
      } else {
        timer.cancel();
      }
    });
  }

  void _updateInputStatus() {
    bool allFilled = true;
    for (var c in _digitControllers) {
      if (c.text.isEmpty) {
        allFilled = false;
        break;
      }
    }
    if (_hasInput != allFilled) {
      setState(() => _hasInput = allFilled);
    }
  }

  void _triggerErrorAnimation() {
    if (!mounted) return;
    setState(() => _hasError = true);

    _errorController.forward(from: 0);

    Future.delayed(const Duration(milliseconds: 800), () {
      if (!mounted) return;
      setState(() => _hasError = false);
    });
  }

  Future<void> _verifyCode() async {
    String code = _digitControllers.map((c) => c.text).join('');
    if (code.length != 4) {
      setState(() {
        _errorMessage = 'Please enter the 4-digit code';
      });
      _triggerErrorAnimation();
      return;
    }

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final api = ApiService();
    final response = await api.verifyOTP(widget.phone, code);

    if (!mounted) {
      Navigator.pop(context);
      return;
    }

    Navigator.pop(context);

    if (response['success']) {
      final token = response['token'];
      final user = response['user'];

      print('LOGIN SUCCESS');
      print('TOKEN: $token');
      print('USER: $user');

      Navigator.pushReplacementNamed(context, '/home');
    } else {
      setState(() {
        _errorMessage = response['message'] ?? 'Verification failed';
      });
      _triggerErrorAnimation();
    }
  }

  Future<void> _resendCode() async {
    if (_secondsRemaining > 0) return;

    final api = ApiService();

    _timer.cancel();
    setState(() {
      _secondsRemaining = 120;
      _errorMessage = ''; // clear old error
    });
    _startTimer();

    for (var c in _digitControllers) {
      c.clear();
    }
    setState(() => _hasInput = false);
    FocusScope.of(context).requestFocus(_digitFocusNodes[0]);

    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (_) => const Center(child: CircularProgressIndicator()),
    );

    final result = await api.sendOTP(widget.phone);

    if (!mounted) {
      Navigator.pop(context);
      return;
    }

    Navigator.pop(context);

    if (result['success'] == true) {
      try {
        if (widget.otpData is Map) {
          widget.otpData.clear();
          widget.otpData.addAll(Map<String, dynamic>.from(result['data']));
        }
      } catch (_) {}

      setState(() {
        _errorMessage = 'A new code has been sent';
      });
    } else {
      setState(() {
        _errorMessage = result['message'] ?? 'Failed to send code';
      });
    }
  }

  String _formatTime() {
    int minutes = _secondsRemaining ~/ 60;
    int seconds = _secondsRemaining % 60;
    return '${minutes.toString().padLeft(2, '0')}:${seconds.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    for (var c in _digitControllers) {
      c.dispose();
    }
    for (var f in _digitFocusNodes) {
      f.dispose();
    }
    _animController.dispose();
    _timer.cancel();
    _errorController.dispose();
    super.dispose();
  }

  Widget _buildDigitField(int index, double width, double height) {
    final borderColor = _hasError ? Colors.red : AppColors.neutral200;
    return AnimatedBuilder(
      animation: _errorController,
      builder: (context, child) {
        final progress = _shakeAnimation.value;
        final double shakeAmplitude = _hasError ? 8.0 : 0.0;
        final double offsetX =
            (math.sin(progress * math.pi * 6) * shakeAmplitude) * (progress);
        return Transform.translate(offset: Offset(offsetX, 0), child: child);
      },
      child: SizedBox(
        width: width,
        height: height,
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
            border: Border.all(color: borderColor, width: 2),
          ),
          child: Center(
            child: TextField(
              controller: _digitControllers[index],
              focusNode: _digitFocusNodes[index],
              keyboardType: TextInputType.number,
              textAlign: TextAlign.center,
              maxLength: 1,
              style: TextStyle(fontSize: 24 * s, fontWeight: FontWeight.bold),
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
                  FocusScope.of(
                    context,
                  ).requestFocus(_digitFocusNodes[index + 1]);
                }
                if (value.isEmpty && index > 0) {
                  FocusScope.of(
                    context,
                  ).requestFocus(_digitFocusNodes[index - 1]);
                }
              },
            ),
          ),
        ),
      ),
    );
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
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            height: headerHeight,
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
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: List.generate(4, (index) {
                              return _buildDigitField(
                                index,
                                digitWidth,
                                fieldHeight,
                              );
                            }),
                          ),

                          // ERROR TEXT UNDER BOXES
                          if (_errorMessage.isNotEmpty) ...[
                            const SizedBox(height: 10),
                            Text(
                              _errorMessage,
                              style: TextStyle(
                                color: Colors.red,
                                fontSize: 13 * s,
                                fontWeight: FontWeight.w600,
                              ),
                            ),
                          ],

                          SizedBox(height: size.height * 0.04 * s),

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

                          SizedBox(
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

                          RichText(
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
                                    color: AppColors
                                        .neutral400, // یا رنگ لینک دلخواه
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
                                    color: AppColors.neutral400,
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
