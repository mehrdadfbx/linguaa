import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/constants/app_colors.dart';

class CourseScreen extends StatefulWidget {
  const CourseScreen({super.key});

  @override
  State<CourseScreen> createState() => _CourseScreenState();
}

class _CourseScreenState extends State<CourseScreen> {
  // مسیر آیکون‌ها و داده مراحل
  final List<Map<String, dynamic>> steps = [
    {
      "title": "Had better",
      "isCompleted": true,
      "progress": 1.0,
      "icon": 'assets/SVG/Btntikb.png',
      "number": null,
    },
    {
      "title": "Enough and too",
      "isCompleted": false,
      "progress": 0.4,
      "icon": 'assets/SVG/Btn2b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.7,
      "icon": 'assets/SVG/Btn3b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.0,
      "icon": 'assets/SVG/Btnkp.png',
      "isLocked": true,
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false, // اینجا تصحیح شد
      "progress": 0.0,
      "icon": 'assets/SVG/Btn5tosy.png',
      "isLocked": true, // قفل شده است
      "number": null,
    },
  ];

  // پیش‌بارگذاری تصاویر برای جلوگیری از لگ هنگام نمایش
  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    for (final s in steps) {
      final String path = s['icon'] as String;
      precacheImage(AssetImage(path), context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF6F7F9),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 20),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 5.0),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/SVG/books.svg',
                      width: 24,
                      height: 24,
                    ),
                    SizedBox(width: 8),
                    Text(
                      'Courses',
                      style: TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                        color: AppColors.neutral500,
                        fontFamily: 'Nunito',
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 10),

              CoursesGrid(),

              // دسته آیکون‌ها (افقی)
              const SizedBox(height: 25),
              _buildLevelCard(),
              const SizedBox(height: 30),
              // لیست مراحل (عمودی)
              StepWidget(steps: steps),
              const SizedBox(height: 0),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelCard() {
    const double circleSize = 75;
    const double cardHeight = 82;
    const double progressValue = 0.2;

    return SizedBox(
      height: cardHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          // 🔹 کارت با عرض کمتر از سمت راست
          Padding(
            padding: EdgeInsets.only(right: circleSize / 4),
            child: Container(
              height: cardHeight,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: const Color(0xFFE8E0FF),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple,
                    blurRadius: 1,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: 25,
                    child: Image.asset(
                      width: 48,
                      height: 48,
                      'assets/SVG/Ava.png',
                      fit: BoxFit.contain,
                    ),
                  ),
                  const SizedBox(width: 15),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: const [
                      Text(
                        "your level",
                        style: TextStyle(
                          color: Colors.deepPurpleAccent,
                          fontSize: 14,
                        ),
                      ),
                      SizedBox(height: 4),
                      Row(
                        children: [
                          Text(
                            "Beginner A1",
                            style: TextStyle(
                              fontSize: 18,
                              fontWeight: FontWeight.bold,
                              color: Color(0xFF454545),
                            ),
                          ),
                          SizedBox(width: 7),
                          Icon(Icons.arrow_forward_ios, size: 18),
                        ],
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),

          // 🔸 دایره درصد – وسط عمودی دقیق
          Positioned(
            right: 0,
            top: (cardHeight - circleSize) / 10, // 🎯 وسط دقیق
            child: Container(
              width: circleSize + 10,
              height: circleSize + 10,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: circleSize - 10,
                    height: circleSize - 10,
                    child: CircularProgressIndicator(
                      value: progressValue,
                      strokeWidth: 10,
                      backgroundColor: const Color(0xFFE6E6E6),
                      valueColor: const AlwaysStoppedAnimation<Color>(
                        Colors.orange,
                      ),
                    ),
                  ),
                  Text(
                    "${(progressValue * 100).round()}%",
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: 15,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class CoursesGrid extends StatelessWidget {
  const CoursesGrid({super.key});

  // کش کردن ویجت‌های آیکون دوره‌ها
  Widget _buildCourseIcon(
    String label,
    String svgAssetName,
    double containerWidth,
    double screenHeight,
  ) {
    return SizedBox(
      width: containerWidth,
      child: Column(
        children: [
          Container(
            width: containerWidth * 0.89,
            height: screenHeight * 0.070,
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: AppColors.primary200, width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.001,
                    bottom: screenHeight * 0.005,
                  ),
                  child: SvgPicture.asset(
                    'assets/SVG/$svgAssetName.svg',
                    width: containerWidth * 0.43,
                    height: containerWidth * 0.43,
                    cacheColorFilter: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontWeight: FontWeight.w700,

                      fontSize: containerWidth * 0.14,
                      color: AppColors.neutral500,
                    ),
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = constraints.maxWidth;
        final screenHeight = MediaQuery.of(context).size.height;
        final iconWidth = (screenWidth - 16) / 5;
        final spacing = screenWidth * 0.001;

        return Container(
          padding: EdgeInsets.all(screenWidth * 0.029),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
            boxShadow: [
              BoxShadow(
                color: Colors.grey.withOpacity(0.1),
                spreadRadius: 1,
                blurRadius: 10,
                offset: const Offset(0, 3),
              ),
            ],
          ),
          child: SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCourseIcon('General', 'general', iconWidth, screenHeight),
                SizedBox(width: spacing),
                _buildCourseIcon('Travel', 'Travel', iconWidth, screenHeight),
                SizedBox(width: spacing),
                _buildCourseIcon('Business', 'Job', iconWidth, screenHeight),
                SizedBox(width: spacing),
                _buildCourseIcon('IELTS', 'Brain', iconWidth, screenHeight),
                SizedBox(width: spacing),
                _buildCourseIcon('TOFEL', 'Headphone', iconWidth, screenHeight),
              ],
            ),
          ),
        );
      },
    );
  }
}

class StepWidget extends StatelessWidget {
  final List<Map<String, dynamic>> steps; // دریافت steps از بیرون

  const StepWidget({
    super.key,
    required this.steps,
  }); // سازنده با پارامتر اجباری

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true, // مهم: برای قرارگیری در Column
      physics:
          const NeverScrollableScrollPhysics(), // غیرفعال کردن اسکرول داخلی
      itemCount: steps.length,
      itemBuilder: (context, index) {
        final step = steps[index];
        return _buildStepItem(
          title: step['title'] as String,
          isCompleted: step['isCompleted'] as bool,
          progress: (step['progress'] as num).toDouble(),
          iconPath: step['icon'] as String,
          number: step['number'] as String?,
          isLocked: step['isLocked'] as bool? ?? false,
          isLast: index == steps.length - 1,
        );
      },
    );
  }

  Widget _buildStepItem({
    required String title,
    required bool isCompleted,
    required double progress,
    required String iconPath,
    String? number,
    bool isLocked = false,
    required bool isLast,
  }) {
    // پالت رنگی
    final Color orange = Colors.orange;
    final Color purple = const Color.fromARGB(255, 108, 0, 203);
    final Color lightOrange = Colors.orange.withOpacity(0.25);
    final Color lineColor = Colors.grey.shade300;
    final Color lockedBorderColor = const Color.fromARGB(255, 227, 227, 227);

    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // ستون آیکون + خط عمودی
          SizedBox(
            width: 75,
            child: Column(
              children: [
                const SizedBox(height: 6),

                // --- بخش اصلی دایره و بوردر ---
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // حالت اول: اگر مرحله کامل شده -> بوردر بنفش کامل
                    if (isCompleted)
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: purple, width: 5),
                        ),
                      )
                    // حالت دوم: اگر قفل است -> بوردر خاکستری کامل
                    else if (isLocked)
                      Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(
                            color: lockedBorderColor,
                            width: 5,
                          ),
                        ),
                      )
                    // حالت سوم: اگر قفل نیست، کامل نشده ولی پیشرفت دارد -> نوار پیشرفت نارنجی
                    else if (progress > 0)
                      SizedBox(
                        width: 70,
                        height: 70,
                        child: CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 5,
                          backgroundColor: lightOrange,
                          valueColor: AlwaysStoppedAnimation<Color>(orange),
                        ),
                      ),

                    // محتوای آیکون (تصویر وسط)
                    Positioned(
                      child: SizedBox(
                        width: 56,
                        height: 56,
                        child: Center(
                          child: _buildIconContent(iconPath: iconPath),
                        ),
                      ),
                    ),
                  ],
                ),

                // خط عمودی اتصال دهنده
                if (!isLast) ...[
                  const SizedBox(height: 0),
                  Expanded(child: Container(width: 2, color: lineColor)),
                ],
              ],
            ),
          ),

          const SizedBox(width: 12),

          // کارت عنوان
          Expanded(
            child: Container(
              margin: const EdgeInsets.only(bottom: 40),
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(15),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.08),
                    blurRadius: 1,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text(
                      title,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Color(0xFF454545),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  const SizedBox(width: 10),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: 16,
                    color: const Color.fromARGB(255, 0, 0, 0),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // فقط آیکونی که آدرسش داده شده رو نشون میده
  Widget _buildIconContent({required String iconPath}) {
    return Image.asset(
      iconPath,
      width: 56,
      height: 56,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.broken_image, size: 24, color: Colors.grey);
      },
    );
  }
}
