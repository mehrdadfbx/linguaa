import 'package:flutter/material.dart';
import 'package:lingua/courses_step/testAntPage.dart';
import '../constants/app_colors.dart';
import 'package:flutter_tts/flutter_tts.dart';

class VocabLearnPageApple extends StatefulWidget {
  const VocabLearnPageApple({super.key});

  @override
  State<VocabLearnPageApple> createState() => _VocabLearnPageAppleState();
}

class _VocabLearnPageAppleState extends State<VocabLearnPageApple> {
  late FlutterTts flutterTts;
  bool isSpeaking = false;

  // وضعیت بازی
  String? selectedOption;
  bool isCorrect = false;
  bool showBottomSheet = false;

  final String correctAnswer = "Apples";
  final List<String> options = ["Apple", "Apples", "Orange", "Coconut"];

  @override
  void initState() {
    super.initState();
    flutterTts = FlutterTts();
    flutterTts.setLanguage("en-US");
    flutterTts.setSpeechRate(0.5);

    flutterTts.setCompletionHandler(() {
      setState(() {
        isSpeaking = false;
      });
    });
  }

  // تابع بررسی جواب
  void checkAnswer(String answer) {
    if (showBottomSheet) return; // قفل کردن کلیک‌ها بعد از انتخاب

    setState(() {
      selectedOption = answer;
      showBottomSheet = true;

      if (answer == correctAnswer) {
        isCorrect = true;
        speakWord("Excellent!");
      } else {
        isCorrect = false;
        speakWord("Oh no");
      }
    });
  }

  Future<void> speakWord(String word) async {
    if (isSpeaking) return;
    setState(() => isSpeaking = true);
    await flutterTts.speak(word);
  }

  void onContinue() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => const TestAntPage()),
    );
    // اینجا می‌توانید به صفحه بعد بروید
    setState(() {
      selectedOption = null;
      isCorrect = false;
      showBottomSheet = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;

    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Stack(
          children: [
            // لایه اصلی محتوا
            Column(
              children: [
                const SizedBox(height: 10),
                _buildHeader(size),
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        _buildImageContainer(size),
                        SizedBox(height: size.height * 0.05),
                        // گرید گزینه‌ها
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 20,
                                mainAxisSpacing: 20,
                                childAspectRatio: 2.2,
                              ),
                          itemCount: options.length,
                          itemBuilder: (context, index) {
                            return _buildOptionButton(options[index]);
                          },
                        ),
                        const SizedBox(
                          height: 120,
                        ), // فاصله برای دیده شدن پشت پنل
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // --- لایه باتم شیت هوشمند (سبز یا قرمز) ---
            AnimatedPositioned(
              duration: const Duration(milliseconds: 400),
              curve: Curves.easeOutBack,
              bottom: showBottomSheet ? 0 : -400,
              left: 0,
              right: 0,
              child: isCorrect ? _buildSuccessSheet() : _buildErrorSheet(),
            ),
          ],
        ),
      ),
    );
  }

  // --- ویجت پنل اشتباه (مطابق تصویر ارسالی شما) ---
  Widget _buildErrorSheet() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: const BoxDecoration(
            color: Color(0xFFFFF0F0), // رنگ صورتی ملایم پس‌زمینه
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Oh, No!",
                style: TextStyle(
                  color: Color(0xFFEE544A),
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                "Correct Answer is: \"$correctAnswer\"",
                style: const TextStyle(
                  color: Color(0xFFEE544A),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              // دکمه Continue قرمز
              GestureDetector(
                onTap: onContinue,
                child: Image.asset(
                  'assets/images/ButtonontinueRed.png',
                  // fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Row(mainAxisAlignment: MainAxisAlignment.center),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset(
            'assets/images/avatar.png',
            width: 80,
            height: 80,
            errorBuilder: (context, error, stackTrace) =>
                const CircleAvatar(radius: 40, child: Icon(Icons.face)),
          ),
        ),
      ],
    );
  }

  // --- ویجت پنل موفقیت (سبز) ---
  Widget _buildSuccessSheet() {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 60, 24, 30),
          decoration: const BoxDecoration(
            color: Color(0xFFE8F9F1),
            borderRadius: BorderRadius.only(
              topLeft: Radius.circular(30),
              topRight: Radius.circular(30),
            ),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                "Excellent!",
                style: TextStyle(
                  color: Color(0xFF46AF7B),
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              const Text(
                "You're correct!",
                style: TextStyle(
                  color: Color(0xFF46AF7B),
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(
                onTap: onContinue,
                child: Image.asset(
                  'assets/images/Buttonontinue.png',
                  // fit: BoxFit.cover,
                  errorBuilder: (context, error, stackTrace) =>
                      const Row(mainAxisAlignment: MainAxisAlignment.center),
                ),
              ),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset(
            'assets/images/avatar.png',
            width: 80,
            height: 80,
            errorBuilder: (context, error, stackTrace) =>
                const CircleAvatar(radius: 40, child: Icon(Icons.face)),
          ),
        ),
      ],
    );
  }

  // سایر ویجت‌های کمکی شما (Header, ImageContainer, Button)
  Widget _buildOptionButton(String text) {
    bool isSelected = selectedOption == text;
    bool isThisCorrect = text == correctAnswer;

    Color bgColor = Colors.white;
    Color borderColor = const Color(0xFFE5E5E5);
    Color textColor = Colors.black87;
    double bottomWidth = 4.0;

    if (isSelected) {
      if (isThisCorrect) {
        bgColor = const Color(0xFF46AF7B);
        borderColor = const Color(0xFF2A724E);
        textColor = Colors.white;
      } else {
        bgColor = const Color(0xFFEE544A);
        borderColor = const Color(0xFFB93D35);
        textColor = Colors.white;
      }
    }

    return GestureDetector(
      onTap: () => checkAnswer(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border(
            bottom: BorderSide(color: borderColor, width: bottomWidth),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }

  Widget _buildHeader(Size size) {
    return Container(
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
                    height: 16, // ارتفاع کمی بیشتر شد تا شبیه تصویر شود
                    child: LayoutBuilder(
                      builder: (context, constraints) {
                        // مقدار درصد پیشرفت (بین 0.0 تا 1.0)
                        const progress = 0.25;
                        final fillWidth = constraints.maxWidth * progress;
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
                                borderRadius: BorderRadius.circular(20),
                              ),
                            ),
                            // 2. قسمت پر شده (Progress Fill)
                            Container(
                              width: fillWidth,
                              height: double.infinity,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: const LinearGradient(
                                  begin: Alignment.topCenter,
                                  end: Alignment.bottomCenter,
                                  colors: [
                                    AppColors.warning500, // نارنجی روشن‌تر بالا
                                    AppColors.secondary500,
                                  ],
                                ),
                              ),
                              // استفاده از ClipRRect برای اینکه محتویات (حباب‌ها) از کادر بیرون نزنند
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(20),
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
                                          color: Colors.white.withOpacity(
                                            0.3,
                                          ), // سفید شفاف
                                          borderRadius: BorderRadius.circular(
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
                                            borderRadius: BorderRadius.circular(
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
                                        decoration: const BoxDecoration(
                                          color: Color(0xFFFFCCAA),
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
    );
  }

  Widget _buildImageContainer(Size size) {
    return Container(
      width: double.infinity,
      height: size.height * 0.35,
      decoration: BoxDecoration(
        color: const Color(0xFFFFF8F3),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/Apples.png',
            height: size.height * 0.35,
            errorBuilder: (c, o, s) =>
                const Icon(Icons.image, size: 80, color: Colors.grey),
          ),
          Positioned(
            height: size.height * 0.07,
            bottom: size.height * 0.04,
            right: size.width * 0.1,
            child: FloatingActionButton(
              onPressed: () => speakWord("Apples"),
              backgroundColor: Colors.white,
              child: Icon(Icons.volume_up, color: Colors.blue[400]),
              // label: const Text("Speak"),
            ),
          ),
        ],
      ),
    );
  }
}
