import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/constants/app_colors.dart';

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
  final int _totalItems = 5; // تعداد آیتم‌های اصلی
  bool _isAnimationCompleted = false;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // ⭐️⭐️ کد کامل ایجاد انیمیشن‌های آیتم‌ها ⭐️⭐️
    for (int i = 0; i < _totalItems; i++) {
      final startTime = 50 * i; // شروع انیمیشن با تأخیر
      final endTime =
          50 * i + 350; // پایان انیمیشن (450 میلی‌ثانیه مدت انیمیشن)

      // اطمینان از اینکه endTime از 800 (مدت کنترلر) بیشتر نشود
      final endMillisecond = endTime.clamp(0, 800);

      _itemAnimations.add(
        Tween<double>(begin: 0.0, end: 1.0).animate(
          CurvedAnimation(
            parent: _animationController,
            curve: Interval(
              startTime / 800, // Normalized start time (0.0 to 1.0)
              endMillisecond / 800, // Normalized end time
              curve: Curves.easeOutCubic,
            ),
          ),
        ),
      );
    }
    // ⭐️⭐️ پایان کد ایجاد انیمیشن‌های آیتم‌ها ⭐️⭐️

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
    final screenWidth = MediaQuery.of(context).size.width;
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
              expandedHeight: screenWidth * 0.12 > desiredAppBarHeight
                  ? screenWidth * 0.12
                  : desiredAppBarHeight + 4.0,
              collapsedHeight: desiredAppBarHeight,
              flexibleSpace: _buildAnimatedFlexibleAppBar(screenWidth),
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

    // ⭐️ شرط اصلی: اگر انیمیشن تمام شده، ویجت ثابت را برگردان
    if (_isAnimationCompleted) {
      return _getItemContent(index, screenWidth); // ⭐️ ارسال پارامتر
    }

    // اگر هنوز در حال انیمیشن است، از AnimatedBuilder استفاده کن
    return AnimatedBuilder(
      animation: _itemAnimations[index],
      builder: (context, child) {
        return Opacity(
          opacity: _itemAnimations[index].value,
          child: Transform.translate(
            offset: Offset(50 * (1 - _itemAnimations[index].value), 0),
            child: child,
          ),
        );
      },
      child: _getItemContent(index, screenWidth), // ⭐️ ارسال پارامتر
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
            SizedBox(height: 16),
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
                    ),
                  ),
                ],
              ),
            ),
            SizedBox(height: 8),
            _CoursesGrid(), // فرض می‌شود _CoursesGrid بهینه است
          ],
        );
      case 2:
        return const Column(
          children: [
            SizedBox(height: 16),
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
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.overlay,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8), // ⭐️ اضافه شدن const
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
                      Icon(
                        Icons.menu,
                        color: AppColors.overlay,
                        size: screenWidth * 0.065, // ⭐️ استفاده از screenWidth
                      ),
                      const SizedBox(width: 15), // ⭐️ استفاده از const
                      Row(
                        children: [
                          Container(
                            padding: EdgeInsets.all(
                              screenWidth * 0.0001, // ⭐️ استفاده از screenWidth
                            ),

                            child: Image.asset(
                              'assets/SVG/AvaUser.png',
                              width: 60,
                              height: 60,
                            ),
                          ),
                          SizedBox(
                            width:
                                screenWidth * 0.01, // ⭐️ استفاده از screenWidth
                          ),
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Text(
                                'Good morning.',
                                style: TextStyle(
                                  fontSize:
                                      screenWidth *
                                      0.035, // ⭐️ استفاده از screenWidth
                                  color: AppColors.neutral300,
                                  fontWeight: FontWeight.w400,
                                ),
                              ),
                              Text(
                                'Hey sobhan !',
                                style: TextStyle(
                                  fontSize:
                                      screenWidth *
                                      0.045, // ⭐️ استفاده از screenWidth
                                  fontWeight: FontWeight.bold,
                                  color: AppColors.overlay,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                      const Spacer(), // ⭐️ استفاده از const
                      Icon(
                        Icons.notifications_none,
                        color: AppColors.overlay,
                        size: screenWidth * 0.065, // ⭐️ استفاده از screenWidth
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

  Widget _buildAnimatedFlexibleAppBar(double screenWidth) {
    // ⭐️ اضافه شدن پارامتر
    // ⭐️ مرحله ۱: اگر انیمیشن کامل شده است، محتوای ثابت را برگردان
    if (_isAnimationCompleted) {
      return _buildFlexibleAppBarContent(screenWidth);
    }

    // ⭐️ مرحله ۲: اگر انیمیشن کامل نشده است، از AnimatedBuilder استفاده کن
    final animation = _itemAnimations.isNotEmpty
        ? _itemAnimations[0]
        : _animationController;

    return AnimatedBuilder(
      animation: animation,
      builder: (context, child) {
        final value = animation.value;

        return Opacity(
          opacity: value,
          child: Transform.translate(
            offset: Offset(50 * (1 - value), 0),
            child: child,
          ),
        );
      },
      child: _buildFlexibleAppBarContent(screenWidth), // ⭐️ ارسال پارامتر
    );
  }
}

// این کلاس را برای کش کردن هر روز ایجاد کنید
class _DayItem extends StatelessWidget {
  final String day;
  final bool isChecked;
  final bool isToday;
  final String badge;
  final bool isRewardClaimed;
  final bool isRewardDay;
  final int dayIndex;

  const _DayItem({
    required this.day,
    required this.isChecked,
    required this.isToday,
    required this.badge,
    required this.isRewardClaimed,
    required this.isRewardDay,
    required this.dayIndex,
  });

  @override
  Widget build(BuildContext context) {
    bool isFutureDay = dayIndex > 0;

    // منطق رنگ و border
    Color backgroundColor;
    Border? border;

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

    return Container(
      width: 50,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: border,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    _buildDayIcon(),
                    const SizedBox(height: 10),
                    Text(
                      day,
                      style: TextStyle(
                        fontSize: 12,
                        color: isToday
                            ? AppColors.secondary500
                            : AppColors.overlay,
                      ),
                    ),
                  ],
                ),
                if (badge.isNotEmpty) _buildBadge(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // کش کردن آیکون‌ها
  Widget _buildDayIcon() {
    return isChecked
        ? SvgPicture.asset(
            'assets/SVG/Checked.svg',
            width: 25,
            height: 25,
            cacheColorFilter: true,
          )
        : SvgPicture.asset(
            'assets/SVG/Cap.svg',
            width: 25,
            height: 25,
            cacheColorFilter: true,
          );
  }

  Widget _buildBadge() {
    return Positioned(
      top: 4,
      right: 4,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 1),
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
    );
  }
}

// بهینه‌سازی کلاس _DailyStreakRow با const constructor و cache کردن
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

  // کش کردن ویجت‌های روز
  Widget _buildDayItem(
    String day,
    bool isChecked, // آیا امروز/روزهای گذشته چک شده؟
    bool isToday, // آیا امروز است؟
    String badge,
    bool isRewardClaimed, // آیا جایزه دریافت شده؟
    bool isRewardDay, // آیا روز جایزه است؟
    int dayIndex, // اضافه کردن index (0 برای امروز)
  ) {
    Color backgroundColor;
    Border? border;

    // تعیین آیا این روز در آینده است؟
    bool isFutureDay = dayIndex > 0; // اگر index مثبت باشد، روز آینده است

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
      // تمام روزهای آینده که چک نشده‌اند
      backgroundColor = Colors.white;
      border = Border.all(
        color: const Color.fromARGB(255, 234, 234, 234),
        width: 1,
      );
    } else if (isRewardDay && !isChecked) {
      // روزهای جایزه که چک نشده‌اند (حتی اگر در آینده نباشند)
      backgroundColor = Colors.white;
      border = Border.all(
        color: const Color.fromARGB(255, 216, 216, 216),
        width: 1,
      );
    } else {
      backgroundColor = Colors.white;
      border = null;
    }

    return Container(
      width: 50,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 40,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: border,
            ),
            child: Stack(
              alignment: Alignment.center,
              children: [
                Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    SvgPicture.asset(
                      isChecked
                          ? 'assets/SVG/Checked.svg'
                          : 'assets/SVG/Cap.svg',
                      width: 25,
                      height: 25,
                      // کش کردن تصاویر SVG
                      cacheColorFilter: true,
                    ),
                    const SizedBox(height: 10),
                    Text(
                      day,
                      style: TextStyle(
                        fontSize: 12,
                        color: isToday
                            ? AppColors.secondary500
                            : AppColors.overlay,
                      ),
                    ),
                  ],
                ),
                if (badge.isNotEmpty)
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
  }

  @override
  Widget build(BuildContext context) {
    final today = DateTime.now();
    final persianMonth = _getPersianMonthName(today.month);
    final persianDay = today.day.toString();

    return Container(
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
                    '$persianDay $persianMonth',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: AppColors.overlay,
                    ),
                  ),
                  const SizedBox(height: 4),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 3),
                decoration: BoxDecoration(
                  color: AppColors.warning500.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.warning500, width: 1),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/SVG/Streak.svg',
                      width: 18,
                      height: 18,
                      cacheColorFilter: true,
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '36',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: AppColors.overlay,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: AppColors.warning500,
                        shape: BoxShape.circle,
                      ),
                      child: Image.asset(
                        'assets/SVG/plus.png', // مسیر فایل PNG
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 14),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildDayItem(
                  'Mon',
                  true,
                  false,
                  '',
                  true,
                  true,
                  -3,
                ), // 3 روز قبل
                _buildDayItem(
                  'Tue',
                  true,
                  false,
                  '',
                  true,
                  true,
                  -2,
                ), // 2 روز قبل
                _buildDayItem('Wed', true, false, '', true, true, -1), // دیروز
                _buildDayItem(
                  'Thu',
                  false,
                  true,
                  '+2',
                  false,
                  true,
                  0,
                ), // امروز
                _buildDayItem('Fri', false, false, '', false, true, 1), // فردا
                _buildDayItem(
                  'Sat',
                  false,
                  false,
                  '',
                  false,
                  false,
                  2,
                ), // پس‌فردا
                _buildDayItem(
                  'Sun',
                  false,
                  false,
                  '',
                  false,
                  false,
                  3,
                ), // 3 روز بعد
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// بهینه‌سازی Courses Grid
class _CoursesGrid extends StatelessWidget {
  const _CoursesGrid();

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
            width: containerWidth * 0.80,
            height: screenHeight * 0.070,
            decoration: BoxDecoration(
              color: AppColors.primary100,
              borderRadius: BorderRadius.circular(15),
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
                    width: containerWidth * 0.45,
                    height: containerWidth * 0.45,
                    cacheColorFilter: true,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: containerWidth * 0.14,
                      color: AppColors.overlay,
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
        final iconWidth = screenWidth * 0.17;
        final spacing = screenWidth * 0.001;

        return Padding(
          padding: EdgeInsets.symmetric(horizontal: screenWidth * 0.04),
          child: Container(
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
            child: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  _buildCourseIcon(
                    'General',
                    'general',
                    iconWidth,
                    screenHeight,
                  ),
                  SizedBox(width: spacing),
                  _buildCourseIcon('Travel', 'Travel', iconWidth, screenHeight),
                  SizedBox(width: spacing),
                  _buildCourseIcon('Business', 'Job', iconWidth, screenHeight),
                  SizedBox(width: spacing),
                  _buildCourseIcon('IELTS', 'Brain', iconWidth, screenHeight),
                  SizedBox(width: spacing),
                  _buildCourseIcon(
                    'TOFEL',
                    'Headphone',
                    iconWidth,
                    screenHeight,
                  ),
                ],
              ),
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
        final cardHeight = constraints.maxWidth * 0.25;
        final bannerHeight = constraints.maxWidth * 0.4;
        final overlapAmount = cardHeight * 0.5;

        return Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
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
                    right: 30,
                    top: 10,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Wdz',
                          style: TextStyle(
                            fontFamily: 'Vazirmatn',
                            fontSize: 32,
                            fontWeight: FontWeight.w600,
                            color: Color.fromARGB(255, 166, 89, 27),
                          ),
                        ),
                        Text(
                          '3days of focus',
                          style: TextStyle(
                            fontFamily: 'Vazirmatn',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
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
                                const Expanded(
                                  child: Text(
                                    'A1-C1',
                                    style: TextStyle(
                                      fontFamily: 'Vazirmatn',
                                      fontSize: 22,
                                      fontWeight: FontWeight.bold,
                                      color: Color(0xFF333333),
                                    ),
                                    textDirection: TextDirection.rtl,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                  ),
                                ),
                                const SizedBox(width: 55),
                                Text(
                                  '19/46',
                                  style: TextStyle(
                                    fontFamily: 'Vazirmatn',
                                    fontSize: cardHeight * 0.15,
                                    color: const Color.fromARGB(
                                      255,
                                      63,
                                      63,
                                      63,
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 6),

                                Text(
                                  'lessons',
                                  style: TextStyle(
                                    fontFamily: 'Vazirmatn',
                                    fontSize: cardHeight * 0.14,
                                    color: const Color(0xFF777777),
                                  ),
                                ),
                                const SizedBox(width: 10),
                              ],
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: cardHeight * 0.45,
                                child: GestureDetector(
                                  onTap: () {},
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
      padding: EdgeInsets.all(screenWidth * 0.02),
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
                        ? screenWidth * 0.045
                        : screenWidth * 0.045,
                    fontWeight: FontWeight.bold,
                    color: AppColors.overlay,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
                SizedBox(height: screenHeight * 0.005),
                Text(
                  'International Tea Day is an opportunity to celebrate Read more ...',
                  style: TextStyle(
                    fontSize: isSmallScreen
                        ? screenWidth * 0.035
                        : screenWidth * 0.038,
                    color: AppColors.overlay,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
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
