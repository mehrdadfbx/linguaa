// برای استفاده از تایمر
import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:lingua/courses_step/LessonPage.dart';

class TestAntPage extends StatefulWidget {
  const TestAntPage({super.key});

  @override
  State<TestAntPage> createState() => _TestAntPageState();
}

class _TestAntPageState extends State<TestAntPage> {
  String? selectedOption;
  bool isCorrect = false;
  bool showBottomSheet = false;

  final String correctAnswer = "The ants are playing in the clothes";
  final List<String> options = [
    "The ants are eating a big cake",
    "The ants are playing in the clothes",
    "The ant are walkingin the garden",
    "The ant are sleeping in their house",
  ];

  @override
  void initState() {
    super.initState();
  }

  // تابع بررسی جواب
  void checkAnswer(String answer) {
    if (showBottomSheet) return;

    final correct = answer == correctAnswer;

    setState(() {
      selectedOption = answer;
      isCorrect = correct;
      showBottomSheet = true;
    });

    showModalBottomSheet(
      context: context,
      isDismissible: false,
      enableDrag: false,
      backgroundColor: Colors.transparent,
      builder: (_) {
        return correct ? _buildSuccessSheet() : _buildErrorSheet();
      },
    );
  }

  void onContinue() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => const LessonScreen()),
    );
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
        child: Column(
          children: [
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
                    GestureDetector(
                      onTap: () {
                        Navigator.pop(context);
                      },
                      child: Container(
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
                                  const progress = 0.5;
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

            const SizedBox(height: 10),

            // --- Main Content ---
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(16),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildImageContainer(size),
                    SizedBox(height: size.height * 0.05),

                    GridView.builder(
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 1,
                            crossAxisSpacing: 20,
                            mainAxisSpacing: 20,
                            childAspectRatio: 6.2,
                          ),
                      itemCount: options.length,
                      itemBuilder: (context, index) {
                        return _buildOptionButton(options[index]);
                      },
                    ),

                    const SizedBox(height: 20),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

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

  Widget _buildImageContainer(Size size) {
    return Container(
      width: double.infinity,
      height: size.height * 0.35,
      decoration: BoxDecoration(borderRadius: BorderRadius.circular(24)),
      child: Stack(
        alignment: Alignment.center,
        children: [
          Image.asset(
            'assets/images/Ant1.png',
            height: size.height * 0.35,
            errorBuilder: (c, o, s) =>
                const Icon(Icons.image, size: 80, color: Colors.grey),
          ),
        ],
      ),
    );
  }
}
