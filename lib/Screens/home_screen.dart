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

    // کنترلر انیمیشن
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    // ایجاد انیمیشن‌های جداگانه برای هر آیتم
    for (int i = 0; i < _totalItems; i++) {
      final delay = i * 100; // تأخیر 100ms بین هر آیتم
      final animation = Tween<double>(begin: 0.0, end: 1.0).animate(
        CurvedAnimation(
          parent: _animationController,
          curve: Interval(
            delay / (_animationController.duration!.inMilliseconds + 500),
            1.0,
            curve: Curves.easeOutCubic,
          ),
        ),
      );
      _itemAnimations.add(animation);
    }

    // شروع انیمیشن‌ها با تأخیر کوتاه
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _animationController.forward();
    });
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: CustomScrollView(
          physics: const BouncingScrollPhysics(),
          slivers: [
            // Sliver AppBar
            SliverAppBar(
              backgroundColor: AppColors.bg,
              elevation: 0,
              automaticallyImplyLeading: false,
              floating: false,
              pinned: false,
              snap: false,
              expandedHeight: MediaQuery.of(context).size.height * 0.085,
              collapsedHeight: MediaQuery.of(context).size.height * 0.085,
              flexibleSpace: _buildAnimatedFlexibleAppBar(),
            ),

            // محتوای اصلی با انیمیشن
            SliverList(
              delegate: SliverChildBuilderDelegate((context, index) {
                return _buildAnimatedItem(index);
              }, childCount: _totalItems),
            ),
          ],
        ),
      ),
    );
  }

  // ساخت آیتم‌های انیمیشن‌دار
  Widget _buildAnimatedItem(int index) {
    // اگر انیمیشن هنوز آماده نیست، کانتینر خالی برگردان
    if (_itemAnimations.isEmpty || index >= _itemAnimations.length) {
      return const SizedBox();
    }

    return AnimatedBuilder(
      animation: _itemAnimations[index],
      builder: (context, child) {
        return Opacity(
          opacity: _itemAnimations[index].value,
          child: Transform.translate(
            offset: Offset(
              50 * (1 - _itemAnimations[index].value), // حرکت از راست به چپ
              0,
            ),
            child: child,
          ),
        );
      },
      child: _getItemContent(index),
    );
  }

  // محتوای هر آیتم
  Widget _getItemContent(int index) {
    switch (index) {
      case 0:
        return const Padding(
          padding: EdgeInsets.fromLTRB(16, 0, 16, 0),
          child: _DailyStreakRow(),
        );
      case 1:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const SizedBox(height: 16),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/SVG/books.svg',
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 8),
                  const Text(
                    'Courses',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.neutral500,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const _CoursesGrid(),
          ],
        );
      case 2:
        return const Column(
          children: [SizedBox(height: 16), OverlapBannerCard()],
        );
      case 3:
        return const SizedBox(height: 60);
      case 4:
        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  SvgPicture.asset(
                    'assets/SVG/tags.svg',
                    width: 24,
                    height: 24,
                    color: AppColors.overlay,
                  ),
                  SizedBox(width: 8),
                  Text(
                    'Daily Magazine',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: AppColors.overlay,
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 8),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: _DailyMagazineCard(),
            ),
            const SizedBox(height: 40),
          ],
        );
      default:
        return const SizedBox();
    }
  }

  // ساخت AppBar انعطاف‌پذیر با انیمیشن
  Widget _buildAnimatedFlexibleAppBar() {
    return AnimatedBuilder(
      animation: _itemAnimations.isNotEmpty
          ? _itemAnimations[0]
          : _animationController,
      builder: (context, child) {
        return Opacity(
          opacity: _itemAnimations.isNotEmpty ? _itemAnimations[0].value : 1.0,
          child: Transform.translate(
            offset: Offset(
              50 *
                  (1 -
                      (_itemAnimations.isNotEmpty
                          ? _itemAnimations[0].value
                          : 1.0)),
              0,
            ),
            child: child,
          ),
        );
      },
      child: LayoutBuilder(
        builder: (context, constraints) {
          final top = constraints.biggest.height;
          final isExpanded = top == MediaQuery.of(context).size.height * 0.12;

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
                      horizontal: MediaQuery.of(context).size.width * 0.04,
                      vertical: isExpanded ? 16 : 8,
                    ),
                    child: Row(
                      children: [
                        Icon(
                          Icons.menu,
                          color: AppColors.overlay,
                          size: MediaQuery.of(context).size.width * 0.065,
                        ),
                        SizedBox(width: 15),
                        Row(
                          children: [
                            Container(
                              padding: EdgeInsets.all(
                                MediaQuery.of(context).size.width * 0.02,
                              ),
                              decoration: BoxDecoration(
                                color: AppColors.primary100,
                                borderRadius: BorderRadius.circular(10),
                              ),
                              child: SvgPicture.asset(
                                'assets/SVG/Profile.svg',
                                width: MediaQuery.of(context).size.width * 0.07,
                                height:
                                    MediaQuery.of(context).size.width * 0.07,
                              ),
                            ),
                            SizedBox(
                              width: MediaQuery.of(context).size.width * 0.03,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Text(
                                  'Good morning.',
                                  style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                        0.035,
                                    color: AppColors.neutral300,
                                    fontWeight: FontWeight.w400,
                                  ),
                                ),
                                Text(
                                  'Hey sobhan !',
                                  style: TextStyle(
                                    fontSize:
                                        MediaQuery.of(context).size.width *
                                        0.045,
                                    fontWeight: FontWeight.bold,
                                    color: AppColors.overlay,
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                        const Spacer(),
                        Icon(
                          Icons.notifications_none,
                          color: AppColors.overlay,
                          size: MediaQuery.of(context).size.width * 0.065,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          );
        },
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
    bool isChecked,
    bool isToday,
    String badge,
    bool isRewardClaimed,
    bool isRewardDay,
  ) {
    Color backgroundColor;
    Border? border;

    if (isRewardClaimed) {
      backgroundColor = AppColors.warning500.withOpacity(0.1);
      border = null;
    } else if (isToday && isRewardDay) {
      backgroundColor = Colors.white;
      border = Border.all(color: AppColors.warning500, width: 1.5);
    } else if (isRewardDay) {
      backgroundColor = Colors.white;
      border = Border.all(color: Colors.grey[400]!, width: 1);
    } else {
      backgroundColor = Colors.white;
      border = null;
    }

    if (isToday && !isRewardDay) {
      backgroundColor = AppColors.warning500.withOpacity(0.3);
      border = Border.all(color: AppColors.warning500, width: 1.5);
    }

    return Container(
      width: 50,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 60,
            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(12),
              border: border,
              boxShadow: [
                BoxShadow(
                  color: Colors.grey.withOpacity(0.1),
                  spreadRadius: 1,
                  blurRadius: 5,
                ),
              ],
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
                      width: 30,
                      height: 30,
                      // کش کردن تصاویر SVG
                      cacheColorFilter: true,
                    ),
                    const SizedBox(height: 2),
                    Text(
                      day,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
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
      padding: const EdgeInsets.all(16),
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
                  const Text(
                    'Today',
                    style: TextStyle(fontSize: 12, color: AppColors.neutral300),
                  ),
                ],
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: AppColors.warning500.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: AppColors.warning500, width: 2),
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
                      child: SvgPicture.asset(
                        'assets/SVG/plus.svg',
                        width: 18,
                        height: 18,
                        cacheColorFilter: true,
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
                _buildDayItem('Mon', true, false, '', true, true),
                _buildDayItem('Tue', true, false, '', true, true),
                _buildDayItem('Wed', true, false, '', true, true),
                _buildDayItem('Thu', false, true, '+2', false, true),
                _buildDayItem('Fri', false, false, '', false, true),
                _buildDayItem('Sat', false, false, '', false, false),
                _buildDayItem('Sun', false, false, '', false, false),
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
            width: containerWidth * 0.8,
            height: screenHeight * 0.075,
            decoration: BoxDecoration(
              color: AppColors.primary200,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: AppColors.primary700, width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.01,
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
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: containerWidth * 0.15,
                      color: AppColors.overlay,
                      fontWeight: FontWeight.w500,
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
                    top: 30,
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Wdz',
                          style: TextStyle(
                            fontFamily: 'Vazirmatn',
                            fontSize: 32,
                            fontWeight: FontWeight.w900,
                            color: Colors.white,
                          ),
                        ),
                        Text(
                          '3days of focus',
                          style: TextStyle(
                            fontFamily: 'Vazirmatn',
                            fontSize: 18,
                            fontWeight: FontWeight.w500,
                            color: Colors.white,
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
              left: constraints.maxWidth * 0.06,
              right: constraints.maxWidth * 0.06,
              child: Card(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(35),
                ),
                margin: EdgeInsets.zero,
                child: Container(
                  height: cardHeight,
                  padding: const EdgeInsets.all(12.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        width: cardHeight * 0.8,
                        height: cardHeight * 0.8,
                        decoration: BoxDecoration(
                          color: const Color(0xFFE3F2FD),
                          borderRadius: BorderRadius.circular(15),
                        ),
                        child: Center(
                          child: SvgPicture.asset(
                            'assets/SVG/Rectangle.svg',
                            width: cardHeight * 0.3,
                            height: cardHeight * 0.3,
                            cacheColorFilter: true,
                          ),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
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
                                const SizedBox(width: 8),
                                Text(
                                  '19/46 lessons',
                                  style: TextStyle(
                                    fontFamily: 'Vazirmatn',
                                    fontSize: cardHeight * 0.14,
                                    color: const Color(0xFF777777),
                                  ),
                                  textDirection: TextDirection.rtl,
                                ),
                              ],
                            ),
                            Align(
                              alignment: Alignment.centerRight,
                              child: SizedBox(
                                height: cardHeight * 0.4,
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
          Container(
            width: screenWidth * 0.16,
            height: screenWidth * 0.16,
            decoration: BoxDecoration(
              color: AppColors.neutral0,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/SVG/46 1.svg',
                width: screenWidth * 0.08,
                height: screenWidth * 0.08,
                cacheColorFilter: true,
                placeholderBuilder: (context) => Container(
                  width: screenWidth * 0.08,
                  height: screenWidth * 0.08,
                  decoration: BoxDecoration(
                    color: AppColors.warning500.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.local_cafe_outlined,
                    color: AppColors.warning500,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
