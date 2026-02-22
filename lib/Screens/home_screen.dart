// ignore_for_file: avoid_print

import 'dart:convert';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:http/http.dart' as http;
import 'package:lingua/Profile_screen/Streak%20Calendar.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:lingua/Screens/Daily%20magazine.dart';
import 'package:lingua/Screens/Notifications.dart';
import 'package:lingua/Screens/lingoue_screen.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:intl/intl.dart';
import 'package:lingua/courses_step/had_better.dart';
import 'package:provider/provider.dart';
import 'package:shimmer/shimmer.dart';

// تغییر HomeScreen به StatefulWidget برای مدیریت انیمیشن
class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _animationController;
  final List<Animation<double>> _itemAnimations = [];
  final int _totalItems = 5;
  bool _isAnimationCompleted = false;

  static const List<String> avatars = [
    'assets/SVG/Ava1.png',
    'assets/SVG/Ava6.png',
    'assets/SVG/Ava2.png',
    'assets/SVG/Ava3.png',
    'assets/SVG/Ava4.png',
    'assets/SVG/Ava5.png',
  ];

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 1200),
      vsync: this,
    );

    for (int i = 0; i < _totalItems; i++) {
      _itemAnimations.add(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            (i * 0.1).clamp(0.0, 1.0),
            ((i * 0.1) + 0.5).clamp(0.0, 1.0),
            curve: Curves.easeOutCubic,
          ),
        ),
      );
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward().then((value) {
        if (mounted) {
          setState(() {
            _isAnimationCompleted = true;
          });
        }
      });
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final double screenWidth = MediaQuery.sizeOf(context).width;
    const double desiredAppBarHeight = 60.0;
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          physics: const ClampingScrollPhysics(),
          slivers: [
            // Sliver AppBar
            SliverAppBar(
              backgroundColor: AppColors.bg,
              elevation: 0,
              automaticallyImplyLeading: false,
              floating: false,
              pinned: false,
              snap: false,
              toolbarHeight: desiredAppBarHeight,
              expandedHeight: desiredAppBarHeight,
              collapsedHeight: desiredAppBarHeight,
              flexibleSpace: _buildFlexibleAppBarContent(screenWidth),
            ),

            // محتوای اصلی با انیمیشن
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                // ⭐️ ارسال screenWidth به متد آیتم
                return _buildAnimatedItem(index, screenWidth);
              }, childCount: _totalItems),
            ),
          ],
        ),
      ),
    );
  }

  // اصلاح متد ساخت آیتم‌های انیمیشن‌دار
  // ⭐️ اضافه شدن پارامتر
  Widget _buildAnimatedItem(int index, double screenWidth) {
    if (_itemAnimations.isEmpty || index >= _itemAnimations.length) {
      return const SizedBox();
    }

    // اگر انیمیشن تمام شده، ویجت ثابت را برگردان (برای جلوگیری از Rebuild بیهوده)
    if (_isAnimationCompleted) {
      return _getItemContent(index, screenWidth);
    }

    // استفاده از انیمیشن‌های پیش‌فرض فلاتر که بسیار روان‌تر هستند
    return FadeTransition(
      opacity: _itemAnimations[index],
      child: SlideTransition(
        position: _itemAnimations[index].drive(
          Tween<Offset>(
            begin: const Offset(0.1, 0), // حرکت از ۱۰ درصد راست به چپ
            end: Offset.zero,
          ),
        ),
        // استفاده از RepaintBoundary برای جدا کردن لایه رندر
        child: RepaintBoundary(child: _getItemContent(index, screenWidth)),
      ),
    );
  }

  // محتوای هر آیتم
  // ⭐️ اضافه شدن پارامتر
  Widget _getItemContent(int index, double screenWidth) {
    switch (index) {
      case 0:
        return const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: _DailyStreakRow(), // فرض می‌شود _DailyStreakRow بهینه است
        );
      case 1:
        return Column(
          // ⭐️ استفاده از const برای Column
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            SizedBox(height: 10),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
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
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral500,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 4),
            CoursesGrid(), // فرض می‌شود _CoursesGrid بهینه است
          ],
        );
      case 2:
        return const Column(
          children: [
            SizedBox(height: 10),
            OverlapBannerCard(),
          ], // فرض می‌شود OverlapBannerCard بهینه است
        );
      case 3:
        return const SizedBox(height: 60);
      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              // ⭐️ اضافه شدن const
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/SVG/tags.svg',
                    width: 24, // ابعاد ثابت هستند، پس نیاز به screenWidth نیست
                    height: 24,
                    color: AppColors.overlay,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Daily Magazine',
                    style: TextStyle(
                      fontFamily: 'Nunito',

                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.overlay,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 5), // ⭐️ اضافه شدن const
            const Padding(
              // ⭐️ اضافه شدن const
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child:
                  _DailyMagazineCard(), // فرض می‌شود _DailyMagazineCard بهینه است
            ),
            const SizedBox(height: 40), // ⭐️ اضافه شدن const
          ],
        );
      default:
        return const SizedBox();
    }
  }

  Widget _buildFlexibleAppBarContent(double screenWidth) {
    // ⭐️ اضافه شدن پارامتر
    // ⭐️ محتوای ثابت و غیرمتحرک AppBar (Child ویجت AnimatedBuilder)
    return LayoutBuilder(
      builder: (context, constraints) {
        final top = constraints.biggest.height;
        // Note: بهتر است از یک ثابت (const) به جای محاسبه در هر فریم استفاده شود
        // ⭐️ استفاده از screenWidth به جای فراخوانی MediaQuery
        final isExpanded = top > 70.0;
        return Container(
          color: AppColors.bg,
          child: Stack(
            children: [
              Positioned.fill(child: Container(color: AppColors.bg)),
              Positioned(
                top: 0,
                left: 0,
                right: 0,
                bottom: 0,
                child: Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: screenWidth * 0.04, // ⭐️ استفاده از screenWidth
                    vertical: isExpanded ? 16 : 8,
                  ),
                  child: Row(
                    children: [
                      GestureDetector(
                        onTap: () {
                          showModalBottomSheet(
                            context: context,
                            isScrollControlled: true, // برای کنترل ارتفاع
                            backgroundColor:
                                Colors.transparent, // برای نمایش borderRadius
                            builder: (context) => SettingsBottomSheet(),
                          );
                        },
                        child: Icon(
                          Icons.menu,
                          color: AppColors.overlay,
                          size: screenWidth * 0.065,
                        ),
                      ),
                      const SizedBox(width: 1), // ⭐️ استفاده از const
                      Row(
                        children: [
                          Consumer<AvatarProvider>(
                            builder: (context, avatarProvider, child) {
                              return Container(
                                padding: EdgeInsets.all(
                                  screenWidth *
                                      0.0001, // ⭐️ استفاده از screenWidth
                                ),
                                child: Image.asset(
                                  avatars[avatarProvider
                                      .mainAvatarIndex], // مسیر آواتار از پروایدر
                                  width: 60,
                                  height: 60,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Container(
                                      color: Colors.white,
                                      child: const Icon(
                                        Icons.person,
                                        color: Color(0xFF19C472),
                                        size: 30,
                                      ),
                                    );
                                  },
                                ),
                              );
                            },
                          ),
                          SizedBox(width: screenWidth * 0.01),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Good morning.',
                                style: TextStyle(
                                  fontFamily: 'Nunito',

                                  fontSize:
                                      screenWidth *
                                      0.032, // ⭐️ استفاده از screenWidth
                                  color: AppColors.neutral500,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                'Hey sobhan !',
                                style: TextStyle(
                                  fontSize:
                                      screenWidth *
                                      0.042, // ⭐️ استفاده از screenWidth
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.overlay,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(), // ⭐️ استفاده از const
                      GestureDetector(
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const NotificationScreen(),
                            ),
                          );
                          // اگر از مسیرهای نام‌گذاری شده استفاده می‌کنید:
                          // Navigator.pushNamed(context, '/notification');
                        },
                        child: Icon(
                          Icons.notifications_none,
                          color: AppColors.overlay,
                          size: screenWidth * 0.065, // همان اندازه قبلی
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        );
      },
    );
  }
}

class _DailyStreakRow extends StatelessWidget {
  const _DailyStreakRow();

  // کش کردن نام ماه‌ها
  static const Map<int, String> _persianMonths = {
    1: 'January',
    2: 'February',
    3: 'March',
    4: 'April',
    5: 'May',
    6: 'June',
    7: 'July',
    8: 'August',
    9: 'September',
    10: 'October',
    11: 'November',
    12: 'December',
  };

  String _getPersianMonthName(int month) {
    return _persianMonths[month] ?? 'January';
  }

  // گرفتن نام روز هفته به انگلیسی
  String _getEnglishWeekday(DateTime date) {
    return DateFormat('E').format(date);
  }

  // کش کردن ویجت‌های روز
  Widget _buildDayItem(
    String day,
    bool isChecked,
    bool isToday,
    String badge,
    bool isRewardClaimed,
    bool isRewardDay,
    int dayIndex,
  ) {
    Color backgroundColor;
    Border? border;

    bool isFutureDay = dayIndex > 0;

    if (isRewardClaimed) {
      backgroundColor = AppColors.warning500.withOpacity(0.1);
      border = null;
    } else if (isToday && isRewardDay) {
      backgroundColor = Colors.white;
      border = Border.all(color: AppColors.warning500, width: 1.5);
    } else if (isToday && !isRewardDay) {
      backgroundColor = AppColors.warning500.withOpacity(0.3);
      border = Border.all(color: AppColors.warning500, width: 1.5);
    } else if (isFutureDay && !isChecked) {
      backgroundColor = Colors.white;
      border = Border.all(
        color: const Color.fromARGB(255, 234, 234, 234),
        width: 1,
      );
    } else if (isRewardDay && !isChecked) {
      backgroundColor = Colors.white;
      border = Border.all(
        color: const Color.fromARGB(255, 216, 216, 216),
        width: 1,
      );
    } else {
      backgroundColor = Colors.white;
      border = null;
    }

    // ساخت ویجت اصلی روز
    Widget dayWidget = Container(
      width: 43,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(7),
              border: border,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                // اگر امروز باشد و چک نشده باشد، فقط عدد روز و +2 نمایش داده شود
                if (isToday && !isChecked)
                  Column(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      const SizedBox(height: 6),
                      // دایره +2
                      Container(
                        width: 20,
                        height: 20,
                        decoration: const BoxDecoration(
                          color: AppColors.warning100,
                          shape: BoxShape.circle,
                        ),
                        child: const Center(
                          child: Text(
                            '+2',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.bold,
                              color: AppColors.secondary500,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 9),
                      // فقط عدد روز نمایش داده شود (بدون کلاه)
                      Text(
                        day, // نام روز (مثلاً Thu)
                        style: TextStyle(
                          fontSize: 10,
                          color: AppColors.secondary500,
                        ),
                      ),
                      const SizedBox(height: 6),
                    ],
                  )
                else
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // برای روزهای دیگر همان منطق قبلی
                      if (!isToday || isChecked)
                        SvgPicture.asset(
                          isChecked
                              ? 'assets/SVG/Checked.svg'
                              : 'assets/SVG/Cap.svg',
                          width: 20,
                          height: 20,
                          cacheColorFilter: true,
                        ),
                      const SizedBox(height: 10),
                      Text(
                        day,
                        style: TextStyle(
                          fontSize: 11,
                          color: isToday
                              ? AppColors.secondary500
                              : AppColors.overlay,
                        ),
                      ),
                    ],
                  ),

                // نشانه‌ها (badges) - فقط برای روزهای غیرامروز یا روزهای چک شده
                if (badge.isNotEmpty && (!isToday || isChecked))
                  Positioned(
                    top: 4,
                    right: 4,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 4,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.warning500,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: AppColors.overlay,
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

    // اگر روز جایزه‌دار است، آن را در یک GestureDetector مصرف‌کننده بپیچید
    if (isRewardDay) {
      dayWidget = GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          // می‌توانید در اینجا اقدام خاصی برای روز جایزه‌دار انجام دهید
          // مثلاً نمایش یک پیام یا باز کردن صفحه جایزه
          print('روز جایزه‌دار لمس شد: $day');
        },
        child: dayWidget,
      );
    }

    return dayWidget;
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    _getPersianMonthName(today.month);
    today.day.toString();
    _getEnglishWeekday(today);

    return GestureDetector(
      onTap: () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => StreakCalendarPage()),
        );
      },
      child: Container(
        padding: const EdgeInsets.all(12),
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
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '3 Days of Streak',
                      style: const TextStyle(
                        fontFamily: 'Nunito',
                        fontSize: 12,
                        fontWeight: FontWeight.w600,
                        color: AppColors.overlay,
                      ),
                    ),
                    const SizedBox(height: 4),
                  ],
                ),
                // ناحیه نشان‌گر ۳۶ که باید از ناوبری مستثنی شود
                GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () {
                    // این ناحیه کلیک را مصرف می‌کند تا به والد نرسد
                    print('نشان‌گر ۳۶ لمس شد');
                    // در صورت نیاز می‌توانید اقدام جداگانه‌ای اینجا تعریف کنید
                  },
                  child: Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 4,
                      vertical: 2,
                    ),
                    decoration: BoxDecoration(
                      color: AppColors.warning500.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(28),
                      border: Border.all(color: AppColors.warning500, width: 1),
                    ),
                    child: Row(
                      children: [
                        SvgPicture.asset(
                          'assets/SVG/Streak.svg',
                          width: 13,
                          height: 13,
                          cacheColorFilter: true,
                        ),
                        const SizedBox(width: 6),
                        const Text(
                          '36',
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 10,
                            fontWeight: FontWeight.w600,
                            color: AppColors.overlay,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.all(1),
                          decoration: const BoxDecoration(
                            color: AppColors.warning500,
                            shape: BoxShape.circle,
                          ),
                          child: Image.asset(
                            'assets/SVG/plus.png',
                            width: 13,
                            height: 13,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
            const SizedBox(height: 14),
            Center(
              child: FittedBox(
                fit: BoxFit.scaleDown,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDayItem('Mon', true, false, '', true, true, -3),
                    _buildDayItem('Tue', true, false, '', true, true, -2),
                    _buildDayItem('Wed', true, false, '', true, true, -1),
                    _buildDayItem(
                      'Thu',
                      false,
                      true,
                      '+2',
                      false,
                      true,
                      0,
                    ), // امروز (جایزه‌دار)
                    _buildDayItem('Fri', false, false, '', false, true, 1),
                    _buildDayItem('Sat', false, false, '', false, false, 2),
                    _buildDayItem('Sun', false, false, '', false, false, 3),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

// بهینه‌سازی Courses Grid

// --- 1. کلاس مدل برای پارس کردن داده‌های API ---
class CourseModel {
  final int id;
  final String title;
  final String? mediaUrl;

  CourseModel({required this.id, required this.title, this.mediaUrl});

  factory CourseModel.fromJson(Map<String, dynamic> json) {
    return CourseModel(
      id: json['id'],
      title: json['title'] ?? '',
      mediaUrl: json['media_url'],
    );
  }
}

// کلاس رنگ‌های فرضی (چون در کد شما ایمپورت نشده بود، اینجا تعریف کردم تا کد اجرا شود)

class CoursesGrid extends StatefulWidget {
  const CoursesGrid({super.key});

  @override
  State<CoursesGrid> createState() => _CoursesGridState();
}

class _CoursesGridState extends State<CoursesGrid> {
  late Future<List<CourseModel>> _coursesFuture;

  @override
  void initState() {
    super.initState();
    _coursesFuture = fetchCourses();
  }

  // تابع تلاش مجدد برای زمان‌هایی که ارور رخ می‌دهد
  void _retryFetch() {
    setState(() {
      _coursesFuture = fetchCourses();
    });
  }

  Future<List<CourseModel>> fetchCourses() async {
    final url = Uri.parse('https://linguaaio.com/api/courses');
    // اضافه کردن تایم‌اوت برای جلوگیری از معطل ماندن طولانی
    final response = await http.get(url).timeout(const Duration(seconds: 10));

    if (response.statusCode != 200) {
      throw Exception('Failed to load courses');
    }

    final jsonResponse = json.decode(response.body);
    // بررسی وجود کلیدها برای جلوگیری از کرش
    if (jsonResponse['Data'] == null ||
        jsonResponse['Data']['courses'] == null) {
      return [];
    }

    final List coursesList = jsonResponse['Data']['courses'];
    return coursesList.map((e) => CourseModel.fromJson(e)).toList();
  }

  // --- ویجت آیتم اصلی (همان ویجت شما با کمی بهینه‌سازی) ---
  Widget _buildCourseIcon(
    String label,
    String? mediaUrl,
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
                  child: mediaUrl != null
                      ? SvgPicture.network(
                          mediaUrl,
                          width: containerWidth * 0.43,
                          height: containerWidth * 0.43,
                          placeholderBuilder: (BuildContext context) =>
                              SizedBox(
                                // استفاده از سایزباکس به جای لودینگ تو در تو
                                width: containerWidth * 0.43,
                                height: containerWidth * 0.43,
                                child: const Center(
                                  child: CircularProgressIndicator(
                                    strokeWidth: 2,
                                  ),
                                ),
                              ),
                        )
                      : Icon(
                          Icons.image_not_supported_outlined,
                          size: containerWidth * 0.43,
                          color: AppColors.neutral500,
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
                    maxLines: 1, // تغییر به 1 خط برای زیبایی بیشتر در سایز کوچک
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

  // --- ویجت شیمر (Loading زیبا) ---
  Widget _buildShimmerLoading(
    double containerWidth,
    double screenHeight,
    double spacing,
  ) {
    return Shimmer.fromColors(
      baseColor: Colors.grey[300]!,
      highlightColor: Colors.grey[100]!,
      child: Row(
        children: List.generate(5, (index) {
          // ساخت 4 آیتم فیک
          return Padding(
            padding: EdgeInsets.only(right: spacing * 0.1),
            child: SizedBox(
              width: containerWidth,
              child: Column(
                children: [
                  Container(
                    width: containerWidth * 0.89,
                    height: screenHeight * 0.070,
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(8),
                    ),
                  ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }

  // --- ویجت نمایش خطا (استاندارد) ---
  Widget _buildErrorView(String errorText) {
    return Center(
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            Icons.wifi_off_rounded, // آیکون قطعی اینترنت
            size: 40,
            color: Colors.grey[400],
          ),

          TextButton.icon(
            onPressed: _retryFetch,
            icon: const Icon(Icons.refresh, size: 22),
            label: const Text("Try Again", style: TextStyle(fontSize: 10)),
            style: TextButton.styleFrom(
              foregroundColor: const Color.fromARGB(
                255,
                29,
                29,
                29,
              ), // رنگ دکمه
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
        final iconWidth = screenWidth * 0.17;
        final spacing = screenWidth * 0.02; // کمی فاصله را بیشتر کردم

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Container(
            height:
                screenHeight * 0.1, // ارتفاع ثابت کانتینر برای جلوگیری از پرش
            padding: EdgeInsets.all(screenWidth * 0.025),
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
            child: FutureBuilder<List<CourseModel>>(
              future: _coursesFuture,
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  // نمایش حالت لودینگ شیمر
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: _buildShimmerLoading(
                      iconWidth,
                      screenHeight,
                      spacing,
                    ),
                  );
                } else if (snapshot.hasError) {
                  // نمایش ویجت خطای کاستوم
                  return _buildErrorView(snapshot.error.toString());
                } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
                  return const Center(child: Text("دوره‌ای یافت نشد"));
                } else {
                  final courses = snapshot.data!;
                  return SingleChildScrollView(
                    scrollDirection: Axis.horizontal,
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: courses.map((course) {
                        return Padding(
                          padding: EdgeInsets.only(right: spacing),
                          child: _buildCourseIcon(
                            course.title,
                            course.mediaUrl,
                            iconWidth,
                            screenHeight,
                          ),
                        );
                      }).toList(),
                    ),
                  );
                }
              },
            ),
          ),
        );
      },
    );
  }
}

// بهینه‌سازی OverlapBannerCard
class OverlapBannerCard extends StatelessWidget {
  const OverlapBannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 400),
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(vertical: 0, horizontal: 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [_buildBannerAndCard()],
          ),
        ),
      ),
    );
  }

  Widget _buildBannerAndCard() {
    return LayoutBuilder(
      builder: (context, constraints) {
        final cardHeight = constraints.maxWidth * 0.27;
        final bannerHeight = constraints.maxWidth * 0.45;
        final overlapAmount = cardHeight * 0.5;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            SizedBox(
              height: bannerHeight,
              width: double.infinity,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: ClipRRect(
                      child: Stack(
                        children: [
                          SvgPicture.asset(
                            'assets/SVG/Section.svg',
                            fit: BoxFit.cover,
                            width: double.infinity,
                            height: double.infinity,
                            cacheColorFilter: true,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const Positioned(
                    right: 80,
                    top: 30,
                    child: Wrap(
                      direction: Axis.vertical,
                      spacing: 2,
                      crossAxisAlignment: WrapCrossAlignment.start,
                      children: [
                        Text(
                          'Wdz',
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 25,
                            height: 1.0,
                            fontWeight: FontWeight.w700,
                            color: Color.fromARGB(255, 166, 89, 27),
                          ),
                        ),
                        Text(
                          '3days of focus',
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 15,
                            height: 1.0,
                            fontWeight: FontWeight.w600,
                            color: Color.fromARGB(255, 166, 89, 27),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(
              bottom: -overlapAmount,
              left: constraints.maxWidth * 0.09,
              right: constraints.maxWidth * 0.06,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(24),
                ),
                margin: EdgeInsets.zero,
                child: Container(
                  height: cardHeight,
                  padding: const EdgeInsets.all(10.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: cardHeight * 0.8,
                        height: cardHeight * 0.8,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(16),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(16),
                          child: Image.asset(
                            'assets/SVG/Rectangle.png',
                            width: cardHeight * 0.7,
                            height: cardHeight * 0.7,
                            fit: BoxFit.cover,
                          ),
                        ),
                      ),
                      const SizedBox(width: 5),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Expanded(
                                  child: FittedBox(
                                    fit: BoxFit.scaleDown,
                                    alignment: Alignment.centerLeft,
                                    child: Text(
                                      'A1-C2',
                                      style: TextStyle(
                                        fontFamily: 'Nunito',
                                        fontSize: cardHeight * 0.16,
                                        fontWeight: FontWeight.bold,
                                        color: Color(0xFF333333),
                                      ),
                                      maxLines: 1,
                                      softWrap: false,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 55),
                                Text(
                                  '19/46',
                                  style: TextStyle(
                                    fontFamily: 'Nunito',
                                    fontSize: cardHeight * 0.13,
                                    color: const Color.fromARGB(255, 0, 0, 0),
                                  ),
                                ),
                                const SizedBox(width: 5),

                                Text(
                                  'lessons',
                                  style: TextStyle(
                                    fontFamily: 'Nunito',
                                    fontSize: cardHeight * 0.12,
                                    color: const Color(0xFF777777),
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: cardHeight * 0.38,
                                child: GestureDetector(
                                  onTap: () {
                                    Navigator.push(
                                      context,
                                      MaterialPageRoute(
                                        builder: (context) => VocabLearnPage(),
                                      ),
                                    );
                                  },
                                  child: SvgPicture.asset(
                                    'assets/SVG/Button1.svg',
                                    fit: BoxFit.contain,
                                    cacheColorFilter: true,
                                  ),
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
            ),
          ],
        );
      },
    );
  }
}

// بهینه‌سازی Daily Magazine Card
class _DailyMagazineCard extends StatelessWidget {
  const _DailyMagazineCard();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 380;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.03),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.15),
            spreadRadius: 2,
            blurRadius: 10,
            offset: const Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'International Tea Day',
                  style: TextStyle(
                    fontSize: isSmallScreen
                        ? screenWidth * 0.04
                        : screenWidth * 0.04,
                    fontWeight: FontWeight.w700,
                    fontFamily: 'Nunito',

                    color: AppColors.overlay,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: screenHeight * 0.005),
                RichText(
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    style: TextStyle(
                      fontFamily: 'Nunito',
                      fontSize: isSmallScreen
                          ? screenWidth * 0.03
                          : screenWidth * 0.03,
                      color: AppColors.overlay,
                      height: 1.4,
                    ),
                    children: [
                      const TextSpan(
                        text:
                            'International Tea Day is an opportunity to celebrate ...   ',
                      ),
                      TextSpan(
                        text: 'Read more ...',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          color: AppColors.neutral500, // رنگ آبی برای لینک
                          decoration: TextDecoration.underline,
                        ),
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            Navigator.push(
                              context,
                              MaterialPageRoute(
                                builder: (context) =>
                                    TeaDayScreen(), // صفحه مقصد
                              ),
                            );
                          },
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
          SizedBox(
            width: screenWidth * 0.19,
            height: screenWidth * 0.19,

            child: Center(
              child: Image.asset(
                'assets/SVG/461.png', // مسیر فایل PNG
                width: screenWidth * 0.18,
                height: screenWidth * 0.18,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
