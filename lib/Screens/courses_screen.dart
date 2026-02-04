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
      "isCompleted": false,
      "progress": 0.0,
      "icon": 'assets/SVG/Btn5tosy.png',
      "isLocked": true,
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.3,
      "icon": 'assets/SVG/Btn6b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.5,
      "icon": 'assets/SVG/Btn7b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.1,
      "icon": 'assets/SVG/Btn8b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.7,
      "icon": 'assets/SVG/Btn9b.png',
      "number": null,
    },
    {
      "title": "Hobbies and Interests",
      "isCompleted": false,
      "progress": 0.9,
      "icon": 'assets/SVG/Btn10b.png',
      "number": null,
    },
  ];
  final List<Map<String, dynamic>> languageLevels = [
    {
      "title": "Beginner A1",
      "icon": "assets/SVG/Ava1.png",
      "isSelected": true,
      "shadowColor": Colors.purple,
    },
    {
      "title": "Elementary A2",
      "icon": "assets/SVG/Ava2.png",
      "isSelected": false,
      "shadowColor": Colors.green,
    },
    {
      "title": "Intermediate B1",
      "icon": "assets/SVG/Ava3.png",
      "isSelected": false,
      "shadowColor": Colors.orange,
    },
    {
      "title": "Upper Intermediate B2",
      "icon": "assets/SVG/Ava4.png",
      "isSelected": false,
      "shadowColor": Colors.pink,
    },
    {
      "title": "Advanced C1",
      "icon": "assets/SVG/Ava5.png",
      "isSelected": false,
      "shadowColor": Colors.amber,
    },
    {
      "title": "Proficiency C2",
      "icon": "assets/SVG/Ava6.png",
      "isSelected": false,
      "shadowColor": Colors.blue,
    },
  ];

  String selectedLevel = "Beginner A1"; // سطح پیش‌فرض انتخاب شده
  String selectedLevelIcon = "assets/SVG/Ava1.png"; // آیکون سطح پیش‌فرض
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
    // گرفتن MediaQuery فقط یک بار در بالاترین سطح
    final mediaQuery = MediaQuery.of(context);
    final screenSize = mediaQuery.size;
    final screenHeight = screenSize.height;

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

              // انتقال screenHeight به CoursesGrid
              CoursesGrid(screenHeight: screenHeight),

              // دسته آیکون‌ها (افقی)
              const SizedBox(height: 25),
              _buildLevelCard(),
              const SizedBox(height: 30),
              // لیست مراحل (عمودی)
              StepWidget(steps: steps),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildLevelCard() {
    // گرفتن ابعاد صفحه
    final screenWidth = MediaQuery.of(context).size.width;

    // محاسبه ابعاد بر اساس عرض صفحه
    final double circleSize = screenWidth * 0.18; // 20% عرض صفحه
    final double cardHeight =
        circleSize * 1.1; // ارتفاع کارت کمی بیشتر از دایره
    final double progressValue = 0.2;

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
              padding: EdgeInsets.symmetric(
                horizontal: screenWidth * 0.04, // 4% عرض صفحه
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFE8E0FF),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.deepPurple,
                    blurRadius: 3,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  CircleAvatar(
                    backgroundColor: Colors.white,
                    radius: circleSize * 0.35, // 35% اندازه دایره
                    child: Image.asset(
                      width: circleSize * 0.6,
                      height: circleSize * 0.6,
                      selectedLevelIcon, // ✅ اینجا باید آیکون انتخاب شده را استفاده کنید
                      fit: BoxFit.contain,
                    ),
                  ),
                  SizedBox(width: screenWidth * 0.03), // 3% عرض صفحه
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          "your level",
                          style: TextStyle(
                            color: Colors.deepPurpleAccent,
                            fontSize: screenWidth * 0.035, // 3.5% عرض صفحه
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                        SizedBox(height: cardHeight * 0.03),
                        // در تابع _buildLevelCard، بخش Text را تغییر دهید:
                        Row(
                          children: [
                            GestureDetector(
                              onTap: _showLevelSelectionBottomSheet,
                              child: Text(
                                selectedLevel, // استفاده از state برای نمایش سطح انتخاب شده
                                style: TextStyle(
                                  fontSize: screenWidth * 0.045,
                                  fontWeight: FontWeight.bold,
                                  color: const Color(0xFF454545),
                                ),
                              ),
                            ),
                            SizedBox(width: screenWidth * 0.015),
                            GestureDetector(
                              onTap: _showLevelSelectionBottomSheet,
                              child: Icon(
                                Icons.arrow_forward_ios,
                                size: screenWidth * 0.035,
                                color: const Color(0xFF454545),
                              ),
                            ),
                          ],
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),

          // 🔸 دایره درصد
          Positioned(
            right: 0,
            top: (cardHeight - circleSize) / 4, // وسط عمودی
            child: Container(
              width:
                  circleSize + screenWidth * 0.03, // کمی بزرگتر از دایره اصلی
              height: circleSize + screenWidth * 0.02,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
              ),
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: circleSize - 13,
                    height: circleSize - 13,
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
                    style: TextStyle(
                      fontWeight: FontWeight.w800,
                      fontSize: screenWidth * 0.030, // 3.5% عرض صفحه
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

  void _showLevelSelectionBottomSheet() async {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    // نمایش BottomSheet و دریافت نتیجه
    final result = await showModalBottomSheet<Map<String, String>>(
      context: context,
      backgroundColor: const Color(0xFFF6F7F9),
      isScrollControlled: true,
      builder: (context) {
        return LevelSelectionBottomSheet(
          currentLevel: selectedLevel,
          currentIcon: selectedLevelIcon,
          languageLevels: languageLevels,
          screenWidth: screenWidth,
          screenHeight: screenHeight,
        );
      },
    );

    // اگر کاربر یک سطح جدید انتخاب کرده باشد
    if (result != null && mounted) {
      setState(() {
        selectedLevel = result['title']!;
        selectedLevelIcon = result['icon']!;
      });
    }
  }
}

// کلاس جداگانه برای BottomSheet انتخاب سطح
class LevelSelectionBottomSheet extends StatefulWidget {
  final String currentLevel;
  final String currentIcon;
  final List<Map<String, dynamic>> languageLevels;
  final double screenWidth;
  final double screenHeight;

  const LevelSelectionBottomSheet({
    super.key,
    required this.currentLevel,
    required this.currentIcon,
    required this.languageLevels,
    required this.screenWidth,
    required this.screenHeight,
  });

  @override
  State<LevelSelectionBottomSheet> createState() =>
      _LevelSelectionBottomSheetState();
}

class _LevelSelectionBottomSheetState extends State<LevelSelectionBottomSheet> {
  late String tempSelectedLevel;
  late String tempSelectedIcon;

  @override
  void initState() {
    super.initState();
    tempSelectedLevel = widget.currentLevel;
    tempSelectedIcon = widget.currentIcon;
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.screenHeight * 0.6,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          children: [
            // Header با آیکون بستن
            Container(
              padding: const EdgeInsets.fromLTRB(20, 20, 16, 16),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Select Your Level",
                    style: TextStyle(
                      fontSize: widget.screenWidth * 0.053,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF454545),
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close),
                    onPressed: () {
                      Navigator.pop(context);
                    },
                  ),
                ],
              ),
            ),

            // لیست آیتم‌ها
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: widget.languageLevels.length,
                itemBuilder: (context, index) {
                  final level = widget.languageLevels[index];
                  final isSelected = tempSelectedLevel == level['title'];

                  return GestureDetector(
                    onTap: () {
                      setState(() {
                        tempSelectedLevel = level['title'] as String;
                        tempSelectedIcon = level['icon'] as String;
                      });

                      // ارسال نتیجه به صفحه اصلی
                      Future.delayed(const Duration(milliseconds: 300), () {
                        Navigator.pop(context, {
                          'title': tempSelectedLevel,
                          'icon': tempSelectedIcon,
                        });
                      });
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 20),
                      padding: EdgeInsets.all(widget.screenWidth * 0.025),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(20),
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? (level['shadowColor'] as Color).withOpacity(
                                    0.9,
                                  )
                                : Colors.black.withOpacity(0.19),
                            blurRadius: isSelected ? 3 : 3,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          // عکس PNG در گوشه سمت چپ
                          Container(
                            width: 50,
                            height: 50,
                            margin: EdgeInsets.only(
                              right: widget.screenWidth * 0.04,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                              border: Border.all(
                                color: Colors.grey.shade200,
                                width: 1,
                              ),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(9),
                              child: Image.asset(
                                level['icon'] as String,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: (level['shadowColor'] as Color)
                                        .withOpacity(0.2),
                                  );
                                },
                              ),
                            ),
                          ),

                          // متن‌ها
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  level['title'] as String,
                                  style: TextStyle(
                                    fontSize: widget.screenWidth * 0.04,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF454545),
                                  ),
                                ),
                              ],
                            ),
                          ),

                          // آیکون سمت راست - تیک خالی برای انتخاب شده
                          Container(
                            width: 28,
                            height: 28,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: isSelected
                                  ? Colors.transparent
                                  : Colors.transparent,
                            ),
                            child: Center(
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      size: 24,
                                      color: Colors.green,
                                    )
                                  : Icon(
                                      Icons.arrow_forward_ios,
                                      size: 20,
                                      color: Colors.grey.shade600,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class CoursesGrid extends StatelessWidget {
  const CoursesGrid({super.key, required double screenHeight});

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
  final List<Map<String, dynamic>> steps;

  const StepWidget({super.key, required this.steps});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // محاسبه ابعاد بر اساس عرض موجود
        final containerWidth = constraints.maxWidth;
        final circleSize = containerWidth * 0.18; // 18% عرض کل
        final iconSize = circleSize * 0.75; // 75% اندازه دایره

        return ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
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
              circleSize: circleSize,
              iconSize: iconSize,
              containerWidth: containerWidth,
            );
          },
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
    required double circleSize,
    required double iconSize,
    required double containerWidth,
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
            width: circleSize + 10, // کمی فضای اضافه
            child: Column(
              children: [
                SizedBox(height: circleSize * 0.08), // فاصله از بالا
                Stack(
                  alignment: Alignment.center,
                  children: [
                    // حالت اول: اگر مرحله کامل شده -> بوردر بنفش کامل
                    if (isCompleted)
                      Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: purple, width: 5),
                        ),
                      )
                    // حالت دوم: اگر قفل است -> بوردر خاکستری کامل
                    else if (isLocked)
                      Container(
                        width: circleSize,
                        height: circleSize,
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
                        width: circleSize,
                        height: circleSize,
                        child: CircularProgressIndicator(
                          value: progress.clamp(0.0, 1.0),
                          strokeWidth: 5,
                          backgroundColor: lightOrange,
                          valueColor: AlwaysStoppedAnimation<Color>(orange),
                        ),
                      )
                    // حالت چهارم: اگر هیچ کدام نیست (پیشرفت صفر و قفل نیست)
                    else
                      Container(
                        width: circleSize,
                        height: circleSize,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: lightOrange, width: 5),
                        ),
                      ),

                    // محتوای آیکون (تصویر وسط)
                    Positioned(
                      child: SizedBox(
                        width: iconSize,
                        height: iconSize,
                        child: Center(
                          child: _buildIconContent(iconPath: iconPath),
                        ),
                      ),
                    ),
                  ],
                ),

                // خط عمودی اتصال دهنده
                if (!isLast) ...[
                  SizedBox(height: circleSize * 0.08),
                  Expanded(child: Container(width: 2, color: lineColor)),
                ],
              ],
            ),
          ),

          SizedBox(width: containerWidth * 0.04), // فاصله بین دایره و کارت
          // کارت عنوان
          Expanded(
            child: Container(
              margin: EdgeInsets.only(bottom: circleSize * 0.6),
              padding: EdgeInsets.all(containerWidth * 0.055),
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
                      style: TextStyle(
                        fontSize: containerWidth * 0.04,
                        color: const Color(0xFF454545),
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ),
                  SizedBox(width: containerWidth * 0.02),
                  Icon(
                    Icons.arrow_forward_ios,
                    size: containerWidth * 0.035,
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

  Widget _buildIconContent({required String iconPath}) {
    return Image.asset(
      iconPath,
      fit: BoxFit.contain,
      errorBuilder: (context, error, stackTrace) {
        return const Icon(Icons.broken_image, size: 24, color: Colors.grey);
      },
    );
  }
}
