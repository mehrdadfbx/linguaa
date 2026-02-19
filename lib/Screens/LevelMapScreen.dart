import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:lingua/Widget/RoadPainter.dart'; // مطمئن شو مسیر ایمپورت درسته
import 'package:lingua/constants/app_colors.dart';
import 'package:provider/provider.dart'; // مطمئن شو مسیر ایمپورت درسته

class LevelMapScreen extends StatefulWidget {
  const LevelMapScreen({super.key});

  @override
  State<LevelMapScreen> createState() => _LevelMapScreenState();
}

class _LevelMapScreenState extends State<LevelMapScreen> {
  // کنترلر برای تشخیص اسکرول
  ScrollController? _scrollController; // تغییر این خط

  // تنظیمات نقشه
  final double roadHeight = 4000.0;
  final double itemSpacing = 150.0; // فاصله بین دکمه‌ها
  final int itemsPerUnit = 6; // 5 دکمه + 1 ستاره

  // لیست موضوعات (بعداً از API میاد)
  final List<String> topics = [
    "Nature",
    "Travel",
    "Food ",
    "Family ",
    "Work ",
    "Sports ",
    "Science ",
  ];
  final Map<String, List<String>> levelNamesMap = {
    "Nature": [
      "Forest Basics",
      "River Crossing",
      "Mountain Hike",
      "Wild Animals",
      "Weather Report",
    ],
    "Travel": [
      "Airport Check-in",
      "Booking Hotel",
      "Asking Directions",
      "Packing Bags",
      "Souvenirs",
    ],
    "Food": [
      "Ordering Meal",
      "Vegetables",
      "Cooking Time",
      "Restaurant",
      "Drinks",
    ],
    // برای سایر موضوعات هم می‌تونید لیست اضافه کنید، اگر نباشه دیفالت نشون میده
  };
  String currentLevelTitle = "Select a Level";
  String currentTopic = "Nature";

  @override
  void initState() {
    super.initState();
    _scrollController = ScrollController(); // اینجا مقداردهی می‌شود
    _scrollController!.addListener(_onScroll);
  }

  @override
  void dispose() {
    _scrollController?.dispose(); // تغییر به ?.
    super.dispose();
  }

  // تابع تشخیص اسکرول برای تغییر متن هدر
  void _onScroll() {
    if (!_scrollController!.hasClients) return; // تغییر به !.

    // محاسبه: الان در کدام یونیت (دسته 6 تایی) هستیم؟
    // ارتفاع هر یونیت = فاصله دکمه‌ها * تعداد آیتم در یونیت
    double unitHeight = itemSpacing * itemsPerUnit;

    // آفست فعلی اسکرول رو میگیریم (با کمی اصلاح برای اینکه زودتر تغییر کنه)
    double offset = _scrollController!.offset + 200; // تغییر به !.

    int unitIndex = (offset / unitHeight).floor();

    // جلوگیری از ارور ایندکس
    if (unitIndex < 0) unitIndex = 0;
    if (unitIndex >= topics.length) unitIndex = topics.length - 1;

    // اگر موضوع تغییر کرد، setState کن
    if (topics[unitIndex] != currentTopic) {
      setState(() {
        currentTopic = topics[unitIndex];
        currentLevelTitle = "Select a Level";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final double headerHeight = 280.0;
    final double topPadding = 8.0;

    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,
        children: [
          SingleChildScrollView(
            controller: _scrollController, // متصل کردن کنترلر
            clipBehavior: Clip.none,
            child: Stack(
              children: [
                // لایه پس‌زمینه (تصاویر تکرار شده)
                Padding(
                  padding: EdgeInsets.only(top: topPadding),
                  child: Column(
                    children: List.generate(
                      5, // تعداد تکرار بک‌گراند
                      (index) => Image.asset(
                        'assets/SVG/MapTopic.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),

                // لایه جاده (نقاشی)
                Padding(
                  padding: const EdgeInsets.only(top: 350),
                  child: Center(
                    child: CustomPaint(
                      painter: WavyRoadPainter(waveCount: 25),
                      size: Size(90, roadHeight),
                    ),
                  ),
                ),

                // لایه دکمه‌های مراحل و ستاره‌ها
                Padding(
                  padding: const EdgeInsets.only(top: 350),
                  child: _buildLevelButtons(roadHeight),
                ),

                // فضای خالی پایین برای اینکه آخرین دکمه زیر نره
                SizedBox(height: roadHeight + 400),
              ],
            ),
          ),

          // هدر ثابت بالا
          _buildHeader(headerHeight),

          // خط منحنی زیر هدر (Border)
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: CustomPaint(
                painter: HeaderCurveBorderPainter(),
                size: Size(MediaQuery.of(context).size.width, headerHeight),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelButtons(double fullHeight) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double roadWidth = 90;

    final painter = WavyRoadPainter(waveCount: 25);
    final Size roadSize = Size(roadWidth, fullHeight);

    final tangents = painter.calculateTangentsBySpacingGlobal(
      roadSize,
      spacing: itemSpacing,
    );

    return SizedBox(
      width: screenWidth,
      height: fullHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(tangents.length, (i) {
          final t = tangents[i];
          final pos = t.position;
          final double screenX = (screenWidth / 2) - (roadWidth / 2) + pos.dx;
          final double screenY = pos.dy;

          int topicIndex = (i / itemsPerUnit).floor();
          if (topicIndex >= topics.length) topicIndex = topics.length - 1;
          String thisBtnTopic = topics[topicIndex];

          int levelIndexInTopic = i % itemsPerUnit; // 0,1,2,3,4 داخل هر تاپیک

          final bool isStar = (i + 1) % itemsPerUnit == 0;
          final bool isStart = i == 0;
          final bool isLocked = !isStart && i > 2; // شرط قفل فعلی شما

          // ─────────────────────── مهم ───────────────────────
          // محاسبه شماره مرحله برای switch (فقط برای مراحل معمولی)
          int displayLevel = 0; // پیش‌فرض

          if (!isStart && !isStar && !isLocked) {
            // می‌توانید از levelIndexInTopic + 1 استفاده کنید
            // یا اگر می‌خواهید شماره جهانی داشته باشید: i + 1
            displayLevel = levelIndexInTopic + 0; // → 1,2,3,4,5 داخل هر تاپیک
            // اگر می‌خواهید شماره سراسری: displayLevel = i + 1;
          }

          double iconWidth = 70.0;
          double iconHeight = 70.0;
          if (isStart) {
            iconWidth = 95.0;
            iconHeight = 95.0;
          }
          if (isStar) {
            iconWidth = 85.0;
            iconHeight = 85.0;
          }

          final double offsetX = iconWidth / 2;
          final double offsetY = iconHeight / 2;
          return Positioned(
            left: screenX - offsetX,
            top: screenY - offsetY,
            child: GestureDetector(
              onTap: () {
                if (!isLocked) {
                  // 4. لاجیک پیدا کردن نام مرحله
                  String levelName = "Bonus Level"; // پیش‌فرض برای ستاره‌ها

                  if (!isStar) {
                    // چک میکنیم آیا برای این تاپیک لیستی داریم؟
                    List<String>? names = levelNamesMap[thisBtnTopic];

                    // چک میکنیم آیا برای این مرحله نامی داریم؟
                    if (names != null && levelIndexInTopic < names.length) {
                      levelName = names[levelIndexInTopic];
                    } else {
                      // اگر اسم خاصی نداشتیم
                      levelName =
                          "$thisBtnTopic - Level ${levelIndexInTopic + 1}";
                    }
                  }

                  // آپدیت کردن متن هدر
                  setState(() {
                    currentLevelTitle = levelName;
                    // اگر میخوای با کلیک روی دکمه، تایتل اصلی هم عوض بشه (حتی اگر اسکرول نشده):
                    // currentTopic = thisBtnTopic;
                  });

                  debugPrint('Clicked: $levelName');
                }
              },
              child: _buildItemImage(
                isStart,
                isStar,
                isLocked,
                iconWidth,
                iconHeight,
                displayLevel, // ← اینجا پاس داده می‌شود              ),
              ),
            ),
          );
        }),
      ),
    );
  }

  // ویجت کمکی برای انتخاب تصویر مناسب
  Widget _buildItemImage(
    bool isStart,
    bool isStar,
    bool isLocked,
    double w,
    double h,
    int level, // شماره مرحله (مثلاً 1،2،3،...)
  ) {
    String assetName;

    if (isStart) {
      assetName = 'assets/SVG/StartIcon.png';
    } else if (isStar) {
      assetName = 'assets/SVG/star.png';
    } else if (isLocked) {
      assetName = 'assets/SVG/Lock.png';
    } else {
      // مراحل باز (غیر قفل)
      switch (level) {
        case 1:
          assetName = 'assets/SVG/Btn1.png';
          break;
        case 2:
          assetName = 'assets/SVG/Btn2.png';
          break;
        default:
          assetName = 'assets/SVG/BtnN.png';
      }
    }

    Widget mainIcon = assetName.endsWith('.svg')
        ? SvgPicture.asset(assetName, width: w, height: h, fit: BoxFit.contain)
        : Image.asset(assetName, width: w, height: h, fit: BoxFit.contain);

    // اضافه کردن ستاره‌ها فقط برای مراحل معمولی باز
    if (!isStart && !isStar && !isLocked) {
      // بعداً این مقدار را از ذخیره‌سازی (Hive/SharedPreferences/...) بخوانید
      int earnedStars = 2; // ← فعلاً تست – بعداً واقعی کنید

      List<Widget> stars = [];
      for (int i = 0; i < 3; i++) {
        // نام فایل‌ها را منطقی کردیم (می‌توانید تغییر دهید)
        String starAsset = (i < earnedStars)
            ? 'assets/SVG/state=on.png' // ستاره پر/رنگی/دریافت‌شده
            : 'assets/SVG/state=off.png'; // ستاره خالی/خاکستری

        double angle = (i - 1) * 0.9;
        double radius = w * 0.6;
        double starSize = 26.0;

        double dx = radius * math.sin(angle);
        double dy = -radius * math.cos(angle);
        stars.add(
          Positioned(
            left: (w / 2) + dx - (starSize / 2),
            top: (h / 2) + dy - (starSize / 2) - 14,
            child: Image.asset(
              starAsset,
              width: starSize,
              height: starSize,
              fit: BoxFit.contain,
            ),
          ),
        );
      }

      return Stack(clipBehavior: Clip.none, children: [mainIcon, ...stars]);
    }

    return mainIcon;
  }

  Widget _buildHeader(double headerHeight) {
    final screenWidth = MediaQuery.of(context).size.width;

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipPath(
        clipper: HeaderCurveClipper(),
        child: Container(
          height: headerHeight,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/SVG/TopicPage.png'),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
            ),
          ),
          padding: EdgeInsets.only(
            top: MediaQuery.of(context).padding.top + 70,
            left: 20,
            right: 20,
          ),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Consumer<AvatarProvider>(
                builder: (context, avatarProvider, child) {
                  return Image.asset(
                    avatarProvider
                        .currentAvatar, // یا مستقیماً AvatarProvider.avatars[avatarProvider.mainAvatarIndex]
                    width: 50,
                    height: 50,
                    fit: BoxFit.cover,
                  );
                },
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'Current Topic:',
                      style: TextStyle(color: Colors.black54, fontSize: 12),
                    ),
                    const SizedBox(height: 2),
                    // متن اصلی (موضوع کلی)
                    Text(
                      currentTopic,
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: screenWidth * 0.05,
                        fontWeight: FontWeight.bold,
                      ),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),

                    // 5. متن جدید (تایتل مرحله)
                    const SizedBox(height: 4), // فاصله کم
                    AnimatedSwitcher(
                      // انیمیشن برای تغییر متن
                      duration: const Duration(milliseconds: 300),
                      child: Text(
                        currentLevelTitle,
                        key: ValueKey<String>(
                          currentLevelTitle,
                        ), // کلید برای انیمیشن
                        style: TextStyle(
                          color: const Color.fromARGB(
                            221,
                            66,
                            66,
                            66,
                          ), // کمی کم‌رنگ‌تر از تایتل اصلی
                          fontSize: screenWidth * 0.045, // فونت کوچک‌تر
                          fontWeight: FontWeight.w600,
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  _diamondBadge("4/5"),
                  const SizedBox(height: 8),
                  _fireBadge("36"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
  // ... (ویجت‌های _diamondBadge, _fireBadge و کلاس‌های Painter بدون تغییر باقی می‌مانند)
  // برای خلوت شدن کد، آن‌ها را تکرار نکردم، همان کدهای قبلی خودت را اینجا استفاده کن.

  Widget _diamondBadge(String count) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final iconSize = screenWidth * 0.04;
        final fontSize = screenWidth * 0.03;

        return Container(
          constraints: BoxConstraints(minWidth: 70, maxWidth: 100),
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.02,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: AppColors.warning100,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.warning500, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/SVG/GemIcon.svg',
                width: iconSize.clamp(12, 16),
                height: iconSize.clamp(12, 16),
                cacheColorFilter: true,
              ),
              SizedBox(width: screenWidth * 0.01),
              Text(
                count,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: fontSize.clamp(9, 12),
                  fontWeight: FontWeight.w600,
                  color: AppColors.overlay,
                ),
              ),
              SizedBox(width: screenWidth * 0.01),
              Container(
                padding: const EdgeInsets.all(1),
                decoration: const BoxDecoration(
                  color: AppColors.warning500,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/SVG/plus.png',
                  width: iconSize.clamp(12, 16),
                  height: iconSize.clamp(12, 16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }

  Widget _fireBadge(String count) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final screenWidth = MediaQuery.of(context).size.width;
        final iconSize = screenWidth * 0.04;
        final fontSize = screenWidth * 0.03;

        return Container(
          constraints: BoxConstraints(minWidth: 80, maxWidth: 100),
          padding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.03,
            vertical: 4,
          ),
          decoration: BoxDecoration(
            color: AppColors.warning100,
            borderRadius: BorderRadius.circular(28),
            border: Border.all(color: AppColors.warning500, width: 1),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              SvgPicture.asset(
                'assets/SVG/Streak.svg',
                width: iconSize.clamp(12, 16),
                height: iconSize.clamp(12, 16),
                cacheColorFilter: true,
              ),
              SizedBox(width: screenWidth * 0.01),
              Text(
                count,
                style: TextStyle(
                  fontFamily: 'Nunito',
                  fontSize: fontSize.clamp(9, 12),
                  fontWeight: FontWeight.w600,
                  color: AppColors.overlay,
                ),
              ),
              SizedBox(width: screenWidth * 0.01),
              Container(
                padding: const EdgeInsets.all(1),
                decoration: const BoxDecoration(
                  color: AppColors.warning500,
                  shape: BoxShape.circle,
                ),
                child: Image.asset(
                  'assets/SVG/plus.png',
                  width: iconSize.clamp(12, 16),
                  height: iconSize.clamp(12, 16),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

// ... Painter Classes (HeaderCurveClipper, HeaderCurveBorderPainter) ...
class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height - 85,
      size.width,
      size.height - 45,
    );
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class HeaderCurveBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..isAntiAlias = true;
    final path = Path();
    path.moveTo(0, size.height - 40);
    path.quadraticBezierTo(
      size.width / 2,
      size.height - 85,
      size.width,
      size.height - 45,
    );
    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
