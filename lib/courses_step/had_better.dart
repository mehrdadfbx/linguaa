import 'dart:async'; // برای استفاده از تایمر
import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/ApplePage.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:string_similarity/string_similarity.dart';

class VocabLearnPage extends StatefulWidget {
  const VocabLearnPage({super.key});

  @override
  State<VocabLearnPage> createState() => _VocabLearnPageState();
}

class _VocabLearnPageState extends State<VocabLearnPage> {
  final stt.SpeechToText _speech = stt.SpeechToText();

  bool _speechInitialized = false;
  bool _isListening = false;
  String _recognizedWords = '';

  final String _correctWord = "Pants";
  final String _phonetic = "/ ænt ɪn jʊr pænts /";

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  Future<void> _initSpeech() async {
    _speechInitialized = await _speech.initialize(
      onError: (err) => debugPrint("Speech error: $err"),
      onStatus: (status) => debugPrint("Speech status: $status"),
    );
    if (mounted) setState(() {});
  }

  // متد جدید برای مدیریت ضبط ۳ ثانیه‌ای
  Future<void> _recordForFixedDuration() async {
    if (!_speechInitialized || _isListening) return;

    setState(() {
      _recognizedWords = '';
      _isListening = true;
    });

    // شروع ضبط
    await _speech.listen(
      onResult: (result) {
        setState(() {
          _recognizedWords = result.recognizedWords;
        });
      },
      // نکته: listenFor اینجا یک محدودیت ایمنی است، اما ما خودمان دستی هم متوقف می‌کنیم
      listenFor: const Duration(seconds: 4),
      localeId: "en_US",
      partialResults: true,
    );

    // ایجاد یک تاخیر ۳ ثانیه‌ای و سپس توقف و بررسی
    Future.delayed(const Duration(seconds: 3), () {
      if (mounted && _isListening) {
        _stopAndCheck();
      }
    });
  }

  Future<void> _stopAndCheck() async {
    await _speech.stop();
    if (!mounted) return;

    setState(() => _isListening = false);

    if (_recognizedWords.trim().isEmpty) {
      _showSnackBar(
        message: "صدایی شنیده نشد، دوباره تلاش کنید",
        color: Colors.grey,
        isSuccess: false,
      );
      return;
    }

    // مقایسه شباهت
    String user = _recognizedWords.toLowerCase().trim();
    String target = _correctWord.toLowerCase().trim();
    double sim = StringSimilarity.compareTwoStrings(user, target);

    // اگر شباهت بالای ۷۰ درصد بود
    if (sim >= 0.70) {
      _showSnackBar(
        message: "عالی بود! تلفظ درست ✓",
        color: Colors.green,
        isSuccess: true, // فلگ موفقیت برای نمایش دکمه ادامه
      );
    } else {
      _showSnackBar(
        message: "نیاز به تمرین: شنیده شد '$_recognizedWords'",
        color: Colors.redAccent,
        isSuccess: false,
      );
    }
  }

  // اسنک‌بار پیشرفته با قابلیت دکمه "ادامه"
  void _showSnackBar({
    required String message,
    required Color color,
    required bool isSuccess,
  }) {
    // پاک کردن اسنک‌بارهای قبلی تا سریع‌ پیام جدید بیاید
    ScaffoldMessenger.of(context).hideCurrentSnackBar();

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Row(
          children: [
            Expanded(
              child: Text(
                message,
                style: const TextStyle(fontFamily: 'Nunito', fontSize: 16),
                textAlign: TextAlign.right,
              ),
            ),
          ],
        ),
        backgroundColor: color,
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
        duration: isSuccess
            ? const Duration(seconds: 6)
            : const Duration(seconds: 3), // اگر موفق بود بیشتر بماند
        action: isSuccess
            ? SnackBarAction(
                label: 'ادامه >',
                textColor: Colors.white,
                backgroundColor: Colors.white.withOpacity(0.3),
                onPressed: () {
                  // نویگیشن به صفحه بعد
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => const VocabLearnPageApple(),
                    ),
                  );
                },
              )
            : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          children: [
            // const SizedBox(height: 16),
            // --- Header: Close Button + Progress Bar ---
            // (بدون تغییر نسبت به کد شما)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 0),
              child: Container(
                padding: EdgeInsets.only(left: 16, right: 16),
                width: MediaQuery.of(context).size.width,
                height: MediaQuery.of(context).size.height * 0.07,
                color: AppColors.neutral0,
                child: Row(
                  children: [
                    // دکمه بستن
                    Container(
                      width: 30,
                      height: 30,
                      decoration: BoxDecoration(
                        color: AppColors.neutral200,
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.close,
                        color: AppColors.neutral400,
                        size: 20,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                    const SizedBox(width: 16),
                    // نوار پیشرفت (کاستوم)
                    Expanded(
                      child: // Progress bar بالا - شبیه تصویر نمونه
                      Stack(
                        children: [
                          Positioned(
                            top: MediaQuery.of(context).size.height * 0.028,
                            left: MediaQuery.of(context).size.width * 0.003,
                            right: MediaQuery.of(context).size.width * 0.05,
                            child: SizedBox(
                              height:
                                  16, // ارتفاع کمی بیشتر شد تا شبیه تصویر شود
                              child: LayoutBuilder(
                                builder: (context, constraints) {
                                  // مقدار درصد پیشرفت (بین 0.0 تا 1.0)
                                  const progress = 0.25;
                                  final fillWidth =
                                      constraints.maxWidth * progress;
                                  return Stack(
                                    children: [
                                      // 1. پس‌زمینه نوار (قسمت خالی - Track)
                                      Container(
                                        width: constraints.maxWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          color: const Color(
                                            0xFFFBE4D5,
                                          ), // رنگ کرم/نارنجی خیلی روشن برای پس‌زمینه
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                        ),
                                      ),
                                      // 2. قسمت پر شده (Progress Fill)
                                      Container(
                                        width: fillWidth,
                                        height: double.infinity,
                                        decoration: BoxDecoration(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          gradient: const LinearGradient(
                                            begin: Alignment.topCenter,
                                            end: Alignment.bottomCenter,
                                            colors: [
                                              AppColors
                                                  .warning500, // نارنجی روشن‌تر بالا
                                              AppColors.secondary500,
                                            ],
                                          ),
                                        ),
                                        // استفاده از ClipRRect برای اینکه محتویات (حباب‌ها) از کادر بیرون نزنند
                                        child: ClipRRect(
                                          borderRadius: BorderRadius.circular(
                                            20,
                                          ),
                                          child: Stack(
                                            children: [
                                              // 3. افکت براق (The Glossy Highlight) - خط روشن بالای نوار
                                              Positioned(
                                                top: 3,
                                                left: 16,
                                                right: 9,
                                                height: 3, // ارتفاع خط براق
                                                child: Container(
                                                  decoration: BoxDecoration(
                                                    color: Colors.white
                                                        .withOpacity(
                                                          0.3,
                                                        ), // سفید شفاف
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          10,
                                                        ),
                                                  ),
                                                ),
                                              ),
                                              // 4. حباب‌ها (Bubbles) سمت چپ
                                              // حباب بزرگ لوبیایی شکل
                                              Positioned(
                                                top: 4,
                                                left: 2,
                                                child: Transform.rotate(
                                                  angle: -0.5, // کمی چرخش
                                                  child: Container(
                                                    width: 7,
                                                    height: 4,
                                                    decoration: BoxDecoration(
                                                      color: const Color(
                                                        0xFFFFCCAA,
                                                      ), // رنگ پوست/نارنجی خیلی روشن
                                                      borderRadius:
                                                          BorderRadius.circular(
                                                            10,
                                                          ),
                                                    ),
                                                  ),
                                                ),
                                              ),
                                              // حباب کوچک دایره‌ای پایین
                                              Positioned(
                                                top: 10,
                                                left: 3.5,
                                                child: Container(
                                                  width: 3,
                                                  height: 3,
                                                  decoration:
                                                      const BoxDecoration(
                                                        color: Color(
                                                          0xFFFFCCAA,
                                                        ),
                                                        shape: BoxShape.circle,
                                                      ),
                                                ),
                                              ),
                                            ],
                                          ),
                                        ),
                                      ),
                                    ],
                                  );
                                },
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

            const SizedBox(height: 0),

            // --- Main Content ---
            Expanded(
              child: SingleChildScrollView(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      width: size.width * 0.75,
                      height: size.width * 0.75,
                      decoration: BoxDecoration(
                        color: AppColors.neutral100,
                        borderRadius: BorderRadius.circular(40),
                      ),
                      padding: const EdgeInsets.all(20),
                      child: Center(
                        child: Image.asset(
                          'assets/images/Ant1.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    const SizedBox(height: 0),
                    Text(
                      _correctWord,
                      style: const TextStyle(
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                        fontFamily: 'Nunito',
                        color: AppColors.neutral500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      _phonetic,
                      style: TextStyle(
                        fontSize: 14,
                        fontFamily: 'Nunito',
                        color: Colors.grey[500],
                        fontStyle: FontStyle.italic,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            // --- Bottom Controls ---
            Padding(
              padding: const EdgeInsets.only(bottom: 30),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  // *** تغییر اصلی اینجاست: دکمه میکروفون ***
                  GestureDetector(
                    // فقط onTap استفاده می‌شود
                    onTap: _recordForFixedDuration,
                    child: Container(
                      width: 100,
                      padding: const EdgeInsets.all(12),
                      child: _isListening
                          ? Image.asset(
                              'assets/images/ButtonVoiceCorrect.png', // عکس حالت ضبط (قرمز یا انیمیشن)
                              fit: BoxFit.cover,
                            )
                          : Image.asset(
                              'assets/images/ButtonVoice1.png',
                            ), // عکس حالت عادی
                    ),
                  ),

                  const SizedBox(height: 30),

                  // دکمه‌های پایین
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      GestureDetector(
                        onTap: () => Navigator.push(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const VocabLearnPageApple(),
                          ),
                        ),
                        child: Image.asset(
                          'assets/images/btn_copy.png',
                          height: 65,
                        ),
                      ),
                      const SizedBox(width: 20),
                      Image.asset('assets/images/btn_speak.png', height: 65),
                      const SizedBox(width: 20),
                      Image.asset('assets/images/btn_slow.png', height: 65),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  @override
  void dispose() {
    _speech.cancel(); // متوقف کردن لیسنر هنگام خروج
    super.dispose();
  }
}
