import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Screens/letsgoScreen.dart';
import 'package:lingua/Widget/customnavbarscreen.dart';
// فرض بر وجود این فایل است

// --- COLOR CONSTANTS ---
const Color kPrimaryGreen = Color(0xFF38B284);
const Color kAccentYellow = Color(0xFFFDCB61);
const Color kBackgroundGray = Color(0xFFF4F5F9);
const Color kLightGreen = Color(0xFFE5F5EF);
const Color kDarkText = Color(0xFF333333);
const Color kLightText = Color(0xFF999999);
const Color kOffWhiteBackground = Color(0xFFF3F6F4);
const Color kSecondaryBlue = Color(0xFF5A94FF);
const Color kCourseIconBackground = Color(0xFFDFFBEC);
const Color kIconGold = Color(0xFFB39F80);

// --- MAIN SCREEN WIDGET ---

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;
  final List<Widget> _pages = const [
    _HomeContent(), // محتوای اصلی صفحه خانه
    Center(
      child: Text("قورباغه", style: TextStyle(color: kDarkText)),
    ),
    Center(
      child: Text("آموزش", style: TextStyle(color: kDarkText)),
    ),
    Center(
      child: Text("مسیر", style: TextStyle(color: kDarkText)),
    ),
    WelcomeScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onFabPressed() => _onItemTapped(0);

  @override
  Widget build(BuildContext context) {
    bool showBottomBar = _selectedIndex != 4;

    return Scaffold(
      extendBody: true,
      backgroundColor: const Color(0xFFF3F6F4),
      body: _pages[_selectedIndex],

      floatingActionButton: showBottomBar
          ? Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.2),
                    blurRadius: 2,
                    spreadRadius: 2,
                    offset: const Offset(0, 4),
                  ),
                  BoxShadow(
                    color: Colors.orange.withOpacity(0.2),
                    blurRadius: 20,
                    spreadRadius: 5,
                    offset: const Offset(0, 8),
                  ),
                ],
              ),
              child: FloatingActionButton(
                backgroundColor: Colors.orange,
                elevation: 0,
                shape: const CircleBorder(),
                onPressed: _onFabPressed,
                child: const Icon(
                  Icons.home_outlined,
                  size: 30,
                  color: Colors.white,
                ),
              ),
            )
          : null,

      floatingActionButtonLocation: showBottomBar
          ? FloatingActionButtonLocation
                .centerDocked // وقتی نویگیشن بار هست
          : null,

      bottomNavigationBar: showBottomBar ? _buildBottomNavBar() : null,
    );
  }

  Widget _buildBottomNavBar() {
    return Container(
      height: 80,
      margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(30),
        child: BottomAppBar(
          color: Colors.white,
          elevation: 10,
          shadowColor: Colors.black.withOpacity(0.1),
          surfaceTintColor: Colors.transparent,
          height: 80,
          notchMargin: 12,
          shape: const CircularNotchedRectangle(),
          child: SizedBox(
            height: 80,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildNav('brand-github-copilot', 1),
                _buildNav('school', 2),
                const SizedBox(width: 60), // فضای خالی برای FAB
                _buildNav('directions', 3),
                _buildNav('Profile1', 4),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNav(String svgAssetName, int index) {
    bool isActive = index == _selectedIndex;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: SizedBox(
        width: 50,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(
              'assets/SVG/$svgAssetName.svg',
              width: 24,
              height: 24,
              colorFilter: ColorFilter.mode(
                isActive ? Colors.black : Colors.grey[400]!,
                BlendMode.srcIn,
              ),
            ),
            const SizedBox(height: 4),
            if (isActive)
              Container(
                width: 15,
                height: 4,
                decoration: BoxDecoration(
                  color: Colors.orange,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _HomeContent extends StatelessWidget {
  const _HomeContent();

  // Helper method for the custom AppBar
  PreferredSizeWidget _buildAppBar(BuildContext context) {
    return PreferredSize(
      preferredSize: Size.fromHeight(
        MediaQuery.of(context).size.height * 0.1,
      ), // 10% ارتفاع صفحه
      child: AppBar(
        backgroundColor: kOffWhiteBackground,
        elevation: 0,
        automaticallyImplyLeading: false,
        title: Row(
          children: [
            // Left Icon/Logo
            Container(
              padding: EdgeInsets.all(MediaQuery.of(context).size.width * 0.02),
              decoration: BoxDecoration(
                color: kLightGreen,
                borderRadius: BorderRadius.circular(10),
              ),
              child: SvgPicture.asset(
                'assets/SVG/Profile.svg',
                width: MediaQuery.of(context).size.width * 0.07,
                height: MediaQuery.of(context).size.width * 0.07,
              ),
            ),
            SizedBox(width: MediaQuery.of(context).size.width * 0.03),
            // Greeting Text
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'Good morning.',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.035,
                    color: kLightText,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                Text(
                  'Hey sobhan !',
                  style: TextStyle(
                    fontSize: MediaQuery.of(context).size.width * 0.045,
                    fontWeight: FontWeight.bold,
                    color: kDarkText,
                  ),
                ),
              ],
            ),
          ],
        ),
        actions: [
          // Notification Bell
          Padding(
            padding: EdgeInsets.only(
              right: MediaQuery.of(context).size.width * 0.04,
            ),
            child: Icon(
              Icons.notifications_none,
              color: kDarkText,
              size: MediaQuery.of(context).size.width * 0.065,
            ),
          ),
        ],
        leading: Padding(
          padding: EdgeInsets.only(
            left: MediaQuery.of(context).size.width * 0.04,
          ),
          child: Icon(
            Icons.menu,
            color: kDarkText,
            size: MediaQuery.of(context).size.width * 0.065,
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // AppBar
        _buildAppBar(context),

        // محتوای صفحه - بدون اسکرول
        Expanded(
          child: ListView(
            physics:
                const NeverScrollableScrollPhysics(), // غیرفعال کردن اسکرول
            children: [
              // 1. Daily Streak/Calendar Row
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: _DailyStreakRow(),
              ),
              const SizedBox(height: 8),

              // 2. Courses Section Header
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
                        color: kDarkText,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 8),
              const _CoursesGrid(),
              const SizedBox(height: 12),

              // 3. Focus/Banner Ad (Wdz)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: FocusBanner(),
              ),
              const SizedBox(height: 0),

              // 4. Main Course Card (A1-C1)
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.0),
                child: _MainCourseCard(),
              ),
              const SizedBox(height: 8),

              // 5. Daily Magazine Header
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/SVG/tags.svg',
                      width: 24,
                      height: 24,
                      color: kDarkText,
                    ),
                    const SizedBox(width: 8),
                    const Text(
                      'Daily Magazine',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kDarkText,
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
            ],
          ),
        ),
      ],
    );
  }
}

// 1. Daily Streak/Calendar Row Widget
class _DailyStreakRow extends StatelessWidget {
  const _DailyStreakRow();
  String _getPersianMonthName(int month) {
    const persianMonths = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return persianMonths[month - 1];
  }

  // اضافه کردن پارامتر جدید برای وضعیت جایزه
  Widget _buildDayItem(
    String day,
    bool isChecked,
    bool isToday,
    String badge,
    bool isRewardClaimed, // وضعیت دریافت جایزه
    bool isRewardDay, // آیا این روز روز دریافت جایزه است؟
  ) {
    // تعیین رنگ‌ها بر اساس منطق جدید
    Color backgroundColor;
    Border? border;

    if (isRewardClaimed) {
      // جایزه دریافت شده - نارنجی کم رنگ
      backgroundColor = kAccentYellow.withOpacity(0.1);
      border = null;
    } else if (isToday && isRewardDay) {
      // امروز و روز دریافت جایزه - سفید با بوردر نارنجی
      backgroundColor = Colors.white;
      border = Border.all(color: kAccentYellow, width: 1.5);
    } else if (isRewardDay) {
      // روزهای دیگر برای دریافت جایزه - سفید با بوردر توسی
      backgroundColor = Colors.white;
      border = Border.all(color: Colors.grey[400]!, width: 1);
    } else {
      // سایر روزها - فقط پس‌زمینه سفید
      backgroundColor = Colors.white;
      border = null;
    }

    // اگر امروز باشد اما روز دریافت جایزه نباشد، همان حالت قبلی
    if (isToday && !isRewardDay) {
      backgroundColor = kAccentYellow.withOpacity(0.3);
      border = Border.all(color: kAccentYellow, width: 1.5);
    }

    return Container(
      width: 50, // تعیین عرض ثابت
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
                    ),
                    const SizedBox(height: 2),
                    Text(
                      day,
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: isToday ? kDarkText : kLightText,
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
                        color: kAccentYellow,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          fontSize: 9,
                          fontWeight: FontWeight.bold,
                          color: kDarkText,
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
          // ردیف بالا: تاریخ و استریک
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              // تاریخ در سمت چپ
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    '$persianDay $persianMonth',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: kDarkText,
                    ),
                  ),
                  const SizedBox(height: 4),
                  const Text(
                    'Today',
                    style: TextStyle(fontSize: 12, color: kLightText),
                  ),
                ],
              ),

              // استریک
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 7, vertical: 4),
                decoration: BoxDecoration(
                  color: kAccentYellow.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: kAccentYellow, width: 2),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/SVG/Streak.svg',
                      width: 18,
                      height: 18,
                    ),
                    const SizedBox(width: 6),
                    const Text(
                      '36',
                      style: TextStyle(
                        fontSize: 15,
                        fontWeight: FontWeight.bold,
                        color: kDarkText,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: const BoxDecoration(
                        color: kAccentYellow,
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        'assets/SVG/plus.svg',
                        width: 18,
                        height: 18,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // روزهای هفته در ردیف پایین
          // توجه: مقادیر isRewardClaimed و isRewardDay باید بر اساس منطق برنامه تنظیم شوند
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
                ), // جایزه دریافت شده
                _buildDayItem(
                  'Tue',
                  true,
                  false,
                  '',
                  true,
                  true,
                ), // جایزه دریافت شده
                _buildDayItem(
                  'Wed',
                  true,
                  false,
                  '',
                  true,
                  true,
                ), // جایزه دریافت شده
                _buildDayItem(
                  'Thu',
                  false,
                  true,
                  '+2',
                  false,
                  true,
                ), // امروز - روز دریافت جایزه
                _buildDayItem(
                  'Fri',
                  false,
                  false,
                  '',
                  false,
                  true,
                ), // روز دریافت جایزه (توسی)
                _buildDayItem(
                  'Sat',
                  false,
                  false,
                  '',
                  false,
                  false,
                ), // روز عادی
                _buildDayItem(
                  'Sun',
                  false,
                  false,
                  '',
                  false,
                  false,
                ), // روز عادی
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 2. Courses Grid Widget
class _CoursesGrid extends StatelessWidget {
  const _CoursesGrid();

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
            width: containerWidth * 0.8, // 85% از عرض کانتینر
            height: screenHeight * 0.075,
            decoration: BoxDecoration(
              color: kCourseIconBackground,
              borderRadius: BorderRadius.circular(15),
              border: Border.all(color: kPrimaryGreen, width: 1.5),
            ),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // ایکون SVG
                Padding(
                  padding: EdgeInsets.only(
                    top: screenHeight * 0.01,
                    bottom: screenHeight * 0.005,
                  ),
                  child: SvgPicture.asset(
                    'assets/SVG/$svgAssetName.svg',
                    width: containerWidth * 0.45,
                    height: containerWidth * 0.45,
                  ),
                ),

                // متن زیر ایکون
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: containerWidth * 0.15, // 15% از عرض کانتینر
                      color: kDarkText,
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
}

// 3. Focus/Banner Ad (Wdz) Widget
class FocusBanner extends StatelessWidget {
  const FocusBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;

    final double desiredHeight = screenSize.height * 0.17;

    return SizedBox(
      width: double.infinity,
      height: desiredHeight,
      child: Stack(
        children: [
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/SVG/Section.svg',
              fit: BoxFit.cover,
              placeholderBuilder: (context) => Container(color: kPrimaryGreen),
            ),
          ),

          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 25.0),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'Wdz',
                    style: TextStyle(
                      fontSize: 32,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                      letterSpacing: 1.5,
                    ),
                  ),
                  Text(
                    '3 days of focus',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w500,
                      color: Colors.white,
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

// 4. Main Course Card (A1-C1) Widget
class _MainCourseCard extends StatelessWidget {
  const _MainCourseCard();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 380;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.02), // 3% از عرض صفحه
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
      child: IntrinsicHeight(
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // عکس SVG در سمت چپ
            Container(
              width: screenWidth * 0.22, // 22% عرض صفحه
              decoration: BoxDecoration(
                color: kSecondaryBlue,
                borderRadius: BorderRadius.circular(20),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: SvgPicture.asset(
                  'assets/SVG/Rectangle.svg',
                  fit: BoxFit.cover,
                  placeholderBuilder: (context) =>
                      Container(color: kPrimaryGreen),
                ),
              ),
            ),

            SizedBox(width: screenWidth * 0.04), // 4% فاصله
            // محتوای سمت راست
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // ردیف اول: متن و تاریخ
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // متن A1-C1
                      Text(
                        'A1-C1',
                        style: TextStyle(
                          fontSize: isSmallScreen
                              ? screenWidth *
                                    0.055 // 5.5% برای صفحه کوچک
                              : screenWidth * 0.06, // 6% برای صفحه بزرگ
                          fontWeight: FontWeight.bold,
                          color: kDarkText,
                        ),
                      ),

                      // تاریخ
                      Text(
                        '19/46 lessons',
                        style: TextStyle(
                          fontSize: isSmallScreen
                              ? screenWidth *
                                    0.035 // 3.5% برای صفحه کوچک
                              : screenWidth * 0.04, // 4% برای صفحه بزرگ
                          color: kLightText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  SizedBox(height: screenHeight * 0.01), // 1% ارتفاع
                  // دکمه در پایین
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          onTap: () {
                            print('Start Course tapped');
                          },
                          child: Container(
                            width: double.infinity,
                            height: screenHeight * 0.055, // 5.5% ارتفاع
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withOpacity(0.15),
                                  spreadRadius: 1,
                                  blurRadius: 8,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(20),
                              child: SvgPicture.asset(
                                'assets/SVG/Button1.svg',
                                fit: BoxFit.cover,
                                width: double.infinity,
                                height: screenHeight * 0.055,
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
          ],
        ),
      ),
    );
  }
}

// 5. Daily Magazine Card Widget
class _DailyMagazineCard extends StatelessWidget {
  const _DailyMagazineCard();

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final isSmallScreen = screenWidth < 380;

    return Container(
      padding: EdgeInsets.all(screenWidth * 0.02), // 4% از عرض صفحه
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
                // عنوان
                Text(
                  'International Tea Day',
                  style: TextStyle(
                    fontSize: isSmallScreen
                        ? screenWidth *
                              0.045 // 4.5% برای صفحه کوچک
                        : screenWidth * 0.045, // 5% برای صفحه بزرگتر
                    fontWeight: FontWeight.bold,
                    color: kDarkText,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),

                SizedBox(height: screenHeight * 0.005), // 0.5% ارتفاع
                // توضیحات
                Text(
                  'International Tea Day is an opportunity to celebrate Read more ...',
                  style: TextStyle(
                    fontSize: isSmallScreen
                        ? screenWidth *
                              0.035 // 3.5% برای صفحه کوچک
                        : screenWidth * 0.038, // 3.8% برای صفحه بزرگتر
                    color: kLightText,
                    height: 1.4,
                  ),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),

          SizedBox(width: screenWidth * 0.04), // 4% فاصله
          // آیکون SVG
          Container(
            width: screenWidth * 0.16, // 16% عرض صفحه
            height: screenWidth * 0.16, // مربع
            decoration: BoxDecoration(
              color: kBackgroundGray,
              borderRadius: BorderRadius.circular(15),
            ),
            child: Center(
              child: SvgPicture.asset(
                'assets/SVG/461.svg',
                width: screenWidth * 0.08, // 8% عرض صفحه
                height: screenWidth * 0.08,
                placeholderBuilder: (context) => Container(
                  width: screenWidth * 0.08,
                  height: screenWidth * 0.08,
                  decoration: BoxDecoration(
                    color: kIconGold.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(8),
                  ),
                  child: const Icon(
                    Icons.local_cafe_outlined,
                    color: kIconGold,
                  ),
                ),
                errorBuilder: (context, error, stackTrace) {
                  return Container(
                    width: screenWidth * 0.08,
                    height: screenWidth * 0.08,
                    decoration: BoxDecoration(
                      color: kIconGold.withOpacity(0.2),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: const Icon(
                      Icons.local_cafe_outlined,
                      color: kIconGold,
                    ),
                  );
                },
              ),
            ),
          ),
        ],
      ),
    );
  }
}
