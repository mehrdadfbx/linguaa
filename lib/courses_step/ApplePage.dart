import 'package:flutter/material.dart';
import '../constants/app_colors.dart';

class VocabLearnPageApple extends StatefulWidget {
  const VocabLearnPageApple({super.key});

  @override
  State<VocabLearnPageApple> createState() => _VocabLearnPageAppleState();
}

class _VocabLearnPageAppleState extends State<VocabLearnPageApple> {
  // وضعیت بازی
  String? selectedOption;
  bool isCorrect = false;
  bool showBottomSheet = false;

  final String correctAnswer = "Apples";

  // لیست گزینه‌ها
  final List<String> options = ["Apple", "Apples", "Orange", "Coconut"];

  // تابع بررسی جواب
  void checkAnswer(String answer) {
    if (isCorrect) return; // اگر قبلا درست جواب داده، قفل شود

    setState(() {
      selectedOption = answer;
      if (answer == correctAnswer) {
        isCorrect = true;
        showBottomSheet = true; // نمایش باتم شیت
        // اینجا می‌توانید صدا پخش کنید
      } else {
        isCorrect = false;
        // اینجا می‌توانید ویبره یا صدای خطا پخش کنید
      }
    });
  }

  void onContinue() {
    // منطق رفتن به صفحه بعد
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(const SnackBar(content: Text("Next Level!")));
    setState(() {
      // ریست کردن برای تست دوباره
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
            // --- لایه اصلی محتوا ---
            Column(
              children: [
                const SizedBox(height: 10),
                // 1. هدر (کد نوار پیشرفت شما)
                _buildHeader(size),

                // 2. محتوای وسط (عکس و گزینه‌ها)
                Expanded(
                  child: SingleChildScrollView(
                    padding: const EdgeInsets.all(16),
                    child: Column(
                      children: [
                        const SizedBox(height: 20),
                        // کانتینر تصویر
                        _buildImageContainer(size),

                        const SizedBox(height: 0),

                        // گرید گزینه‌ها
                        GridView.builder(
                          shrinkWrap: true,
                          physics: const NeverScrollableScrollPhysics(),
                          gridDelegate:
                              const SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                crossAxisSpacing: 30,
                                mainAxisSpacing: 10,
                                childAspectRatio:
                                    2.2, // نسبت عرض به ارتفاع دکمه‌ها
                              ),
                          itemCount: options.length,
                          itemBuilder: (context, index) {
                            return _buildOptionButton(options[index]);
                          },
                        ),
                        // فضای خالی پایین برای اینکه گزینه‌ها پشت باتم شیت نروند
                        const SizedBox(height: 100),
                      ],
                    ),
                  ),
                ),
              ],
            ),

            // --- لایه باتم شیت (انیمیت شده) ---
            AnimatedPositioned(
              duration: const Duration(milliseconds: 300),
              curve: Curves.easeOutBack,
              bottom: showBottomSheet
                  ? 0
                  : -200, // اگر فعال بود بیاید بالا، وگرنه پایین مخفی شود
              left: 0,
              right: 0,
              child: _buildSuccessSheet(),
            ),
          ],
        ),
      ),
    );
  }

  // ویجت هدر و نوار پیشرفت (کد خودتان با کمی تمیزکاری)
  Widget _buildHeader(Size size) {
    return Padding(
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
                                      AppColors
                                          .warning500, // نارنجی روشن‌تر بالا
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
                                              borderRadius:
                                                  BorderRadius.circular(10),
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
      ),
    );
  }

  // ویجت نمایش تصویر
  Widget _buildImageContainer(Size size) {
    return Container(
      width: double.infinity,
      height: 300,
      decoration: BoxDecoration(
        // رنگ پس زمینه صورتی/کرم خیلی روشن مشابه طرح
        color: AppColors.warning100,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Stack(
        alignment: Alignment.center,
        children: [
          // تصویر
          Image.asset(
            'assets/images/Apples.png', // مطمئن شوید عکس در پوشه assets هست
            width: size.width * 1,
            errorBuilder: (c, o, s) => const Icon(
              Icons.image_not_supported,
              size: 100,
              color: Colors.grey,
            ),
          ),
          // آیکون صدا
          Positioned(
            bottom: size.height * 0.025,
            right: size.width * 0.16,
            child: Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 5,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: const Icon(
                Icons.volume_up_rounded,
                color: AppColors.blueIcon,
                size: 32,
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ویجت دکمه گزینه‌ها (اصل کاری)
  Widget _buildOptionButton(String text) {
    // تعیین وضعیت دکمه
    bool isSelected = selectedOption == text;
    bool isThisCorrect = text == correctAnswer;

    // تعیین رنگ‌ها بر اساس وضعیت
    Color bgColor = Colors.white;
    Color borderColor = AppColors.neutral200; // رنگ سایه پایین
    Color textColor = AppColors.textMain;
    double borderWidth = 2.0;
    double bottomWidth = 4.0; // ضخامت حاشیه پایین برای افکت سه بعدی

    if (isSelected) {
      if (isThisCorrect) {
        // حالت انتخاب شده و درست
        bgColor = AppColors.greenMain;
        borderColor = AppColors.greenDark;
        textColor = Colors.white;
        bottomWidth = 0; // دکمه فشار داده شده
      } else {
        // حالت انتخاب شده و غلط
        bgColor = AppColors.redMain;
        borderColor = AppColors.redDark;
        textColor = Colors.white;
      }
    } else if (isCorrect && isThisCorrect) {
      // وقتی جواب درست پیدا شده، سایر گزینه‌ها غیرفعال ولی جواب درست سبز بماند (اختیاری)
      // اینجا فعلا ساده نگه می‌داریم
    }

    return GestureDetector(
      onTap: () => checkAnswer(text),
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 100),
        margin: EdgeInsets.only(
          top: isSelected && isThisCorrect ? 4 : 0,
        ), // حرکت دکمه به پایین
        decoration: BoxDecoration(
          color: bgColor,
          borderRadius: BorderRadius.circular(16),
          border: Border(
            top: BorderSide(
              color: isSelected ? borderColor : AppColors.neutral200,
              width: borderWidth,
            ),
            left: BorderSide(
              color: isSelected ? borderColor : AppColors.neutral200,
              width: borderWidth,
            ),
            right: BorderSide(
              color: isSelected ? borderColor : AppColors.neutral200,
              width: borderWidth,
            ),
            // حاشیه پایین ضخیم‌تر است برای افکت سه بعدی
            bottom: BorderSide(
              color: borderColor,
              width: isSelected && isThisCorrect ? borderWidth : bottomWidth,
            ),
          ),
        ),
        alignment: Alignment.center,
        child: Text(
          text,
          style: TextStyle(
            fontSize: 16,
            fontWeight: FontWeight.bold,
            color: textColor,
          ),
        ),
      ),
    );
  }

  // ویجت باتم شیت موفقیت
  Widget _buildSuccessSheet() {
    return Container(
      padding: const EdgeInsets.all(24),
      decoration: const BoxDecoration(
        color: AppColors.greenLightBg,
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(24),
          topRight: Radius.circular(24),
        ),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: const [
              Icon(Icons.check_circle, color: AppColors.greenMain, size: 30),
              SizedBox(width: 10),
              Text(
                "Excellent!",
                style: TextStyle(
                  color: AppColors.greenMain,
                  fontSize: 24,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Text(
            "You're correct!",
            style: TextStyle(
              color: AppColors.greenMain,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          // دکمه Continue
          GestureDetector(
            onTap: onContinue,
            child: Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 16),
              decoration: BoxDecoration(
                color: AppColors.greenMain,
                borderRadius: BorderRadius.circular(16),
                border: const Border(
                  bottom: BorderSide(color: AppColors.greenDark, width: 4),
                ),
              ),
              child: const Text(
                "CONTINUE",
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  letterSpacing: 1.0,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
