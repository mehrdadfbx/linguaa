import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Screens/letsgoScreen.dart';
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
          : Container(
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
            ),

      floatingActionButtonLocation: showBottomBar
          ? FloatingActionButtonLocation
                .centerDocked // وقتی نویگیشن بار هست
          : FloatingActionButtonLocation.centerFloat, // وقتی نویگیشن بار نیست

      bottomNavigationBar: showBottomBar
          ? Container(
              height: 80,
              margin: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: PhysicalModel(
                color: Colors.transparent,
                borderRadius: BorderRadius.circular(30),
                clipBehavior: Clip.antiAlias,
                child: BottomAppBar(
                  color: Colors.white,
                  notchMargin: 12,
                  shape: const SmoothDeepNotch(),
                  child: SizedBox(
                    height: 80,
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        _buildNav('brand-github-copilot', 1),
                        _buildNav('school', 2),
                        const SizedBox(width: 60),
                        _buildNav('directions', 3),
                        _buildNav('Profile1', 4),
                      ],
                    ),
                  ),
                ),
              ),
            )
          : null,
    );
  }

  Widget _buildNav(String svgAssetName, int index) {
    bool isActive = index == _selectedIndex;

    return GestureDetector(
      onTap: () => _onItemTapped(index),
      child: SizedBox(
        height: 70, // ارتفاع ثابت
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Padding(
              padding: const EdgeInsets.only(bottom: 1), // padding پایین
              child: SvgPicture.asset(
                'assets/SVG/$svgAssetName.svg',
                width: 24, // کمی کوچکتر
                height: 24,
                color: isActive
                    ? const Color.fromARGB(255, 0, 0, 0)
                    : Colors.grey[400],
              ),
            ),
            Container(
              width: isActive ? 15 : 0,
              height: isActive ? 5 : 0,
              decoration: BoxDecoration(
                color: Colors.orange,
                borderRadius: BorderRadius.circular(10),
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
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      // رنگ AppBar با پس‌زمینه یکسان
      backgroundColor: kOffWhiteBackground,
      elevation: 0,
      toolbarHeight: 40,
      automaticallyImplyLeading: false,
      title: Row(
        children: [
          // Left Icon/Logo
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: kLightGreen,
              borderRadius: BorderRadius.circular(10),
            ),
            child: SvgPicture.asset(
              'assets/SVG/Profile.svg',
              width: 30,
              height: 30,
            ),
          ),
          const SizedBox(width: 12),
          // Greeting Text
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Good morning.',
                style: TextStyle(
                  fontSize: 14,
                  color: kLightText,
                  fontWeight: FontWeight.w400,
                ),
              ),
              Text(
                'Hey sobhan !',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kDarkText,
                ),
              ),
            ],
          ),
        ],
      ),
      actions: const [
        // Notification Bell
        Padding(
          padding: EdgeInsets.only(right: 16),
          child: Icon(Icons.notifications_none, color: kDarkText, size: 28),
        ),
      ],
      leading: const Padding(
        padding: EdgeInsets.only(left: 16.0),
        child: Icon(Icons.menu, color: kDarkText, size: 28),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: <Widget>[
        // AppBar
        _buildAppBar(),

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
                child: _FocusBanner(),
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

  Widget _buildDayItem(String day, bool isChecked, bool isToday, String badge) {
    return Container(
      width: 50, // تعیین عرض ثابت
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 60,
            decoration: BoxDecoration(
              color: isToday ? kAccentYellow.withOpacity(0.3) : Colors.white,
              borderRadius: BorderRadius.circular(12),
              border: isToday
                  ? Border.all(color: kAccentYellow, width: 1.5)
                  : null,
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

                      // فیلتر رنگ برای آیکون‌ها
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
    final persianMonth = getPersianMonthName(today.month);
    final persianDay = today.day.toString();

    return Container(
      // margin را حذف کرده و فقط از padding استفاده می‌کنیم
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
                      // فیلتر رنگ برای آیکون استریک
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
                        // فیلتر رنگ برای آیکون پلاس
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 14),

          // روزهای هفته در ردیف پایین
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildDayItem('Mon', true, false, ''),
                _buildDayItem('Tue', true, false, ''),
                _buildDayItem('Wed', true, false, ''),
                _buildDayItem('Thu', false, true, '+2'),
                _buildDayItem('Fri', false, false, ''),
                _buildDayItem('Sat', false, false, ''),
                _buildDayItem('Sun', false, false, ''),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// تابع کمکی برای نام ماه
String getPersianMonthName(int month) {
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

// 2. Courses Grid Widget
class _CoursesGrid extends StatelessWidget {
  const _CoursesGrid();

  Widget _buildCourseIcon(String label, String svgAssetName) {
    return SizedBox(
      width: 70, // تعیین عرض ثابت برای هر آیکون
      child: Column(
        children: [
          Container(
            width: 55,
            height: 60,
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
                  padding: const EdgeInsets.only(top: 8.0, bottom: 4.0),
                  child: SvgPicture.asset(
                    'assets/SVG/$svgAssetName.svg',
                    width: 35,
                    height: 35,
                  ),
                ),

                // متن زیر ایکون
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4.0),
                  child: Text(
                    label,
                    textAlign: TextAlign.center,
                    style: const TextStyle(
                      fontSize: 7,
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

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Container(
        padding: const EdgeInsets.all(10),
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
              _buildCourseIcon('General', 'general'),
              const SizedBox(width: 1),
              _buildCourseIcon('Travel', 'Travel'),
              const SizedBox(width: 1),
              _buildCourseIcon('Business', 'Job'),
              const SizedBox(width: 1),
              _buildCourseIcon('IELTS', 'Brain'),
              const SizedBox(width: 1),
              _buildCourseIcon('TOFEL', 'Headphone'),
            ],
          ),
        ),
      ),
    );
  }
}

// 3. Focus/Banner Ad (Wdz) Widget
class _FocusBanner extends StatelessWidget {
  const _FocusBanner();

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: LayoutBuilder(
        builder: (context, constraints) {
          // محاسبه ارتفاع بر اساس عرض و نسبت تصویر
          final double height =
              constraints.maxWidth * (170 / 400); // فرض: نسبت 400x180

          return SizedBox(
            width: constraints.maxWidth,
            height: height,
            child: Stack(
              children: [
                Positioned.fill(
                  child: SvgPicture.asset(
                    'assets/SVG/Section.svg',
                    fit: BoxFit.cover,
                    placeholderBuilder: (context) =>
                        Container(color: kPrimaryGreen),
                  ),
                ),

                const Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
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
              ],
            ),
          );
        },
      ),
    );
  }
}

// 4. Main Course Card (A1-C1) Widget
class _MainCourseCard extends StatelessWidget {
  const _MainCourseCard();

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(10),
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
            // عکس SVG در سمت چپ - کل ارتفاع
            Container(
              width: 100,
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

            const SizedBox(width: 20),

            // محتوای سمت راست
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      // متن A1-C1
                      const Text(
                        'A1-C1',
                        style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: kDarkText,
                        ),
                      ),

                      // تاریخ
                      const Text(
                        '19/46 lessons',
                        style: TextStyle(
                          fontSize: 16,
                          color: kLightText,
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 1),

                  // فقط عکس PNG به عنوان دکمه کامل
                  Expanded(
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.end,
                      children: [
                        GestureDetector(
                          child: Container(
                            width: double.infinity,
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
                              borderRadius: BorderRadius.circular(30),
                              child: Image.asset(
                                'assets/SVG/Button1.png',
                                fit: BoxFit.cover,
                                height: 48, // ارتفاع عکس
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
    return Container(
      padding: const EdgeInsets.all(15),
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
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'International Tea Day',
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: kDarkText,
                  ),
                ),
                SizedBox(height: 5),
                Text(
                  'International Tea Day is an opportunity to celebrate Read more ...',
                  style: TextStyle(fontSize: 13, color: kLightText),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          const SizedBox(width: 15),
          Container(
            width: 60,
            height: 60,
            decoration: BoxDecoration(
              color: kBackgroundGray,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Icon(
              Icons.local_cafe_outlined,
              color: kIconGold,
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}

// کلاس SmoothDeepNotch - برای برش سفارشی BottomAppBar
class SmoothDeepNotch extends NotchedShape {
  final double radius;

  const SmoothDeepNotch({this.radius = 30});

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    if (guest == null) {
      return Path()
        ..addRRect(RRect.fromRectAndRadius(host, Radius.circular(radius)));
    }

    // مقادیر ثابت برای ابعاد برش (Notch)
    final double notchCenterX = host.width / 2.0;
    const double notchDepth = 40;
    const double notchWidth = 70;

    final double xStart = notchCenterX - notchWidth;
    final double xEnd = notchCenterX + notchWidth;

    final double yTop = host.top;
    final double yBottom = host.top + notchDepth;

    final Path path = Path()
      ..moveTo(host.left, yTop)
      ..lineTo(xStart, yTop)
      // منحنی اول (Cubic Bezier Curve)
      ..cubicTo(
        xStart + 30,
        yTop,
        notchCenterX - 30,
        yBottom,
        notchCenterX,
        yBottom,
      )
      // منحنی دوم
      ..cubicTo(notchCenterX + 30, yBottom, xEnd - 30, yTop, xEnd, yTop)
      ..lineTo(host.right, yTop)
      ..lineTo(host.right, host.bottom)
      // اعمال Radius در گوشه‌های پایین
      ..arcToPoint(
        Offset(host.right - radius, host.bottom),
        radius: Radius.circular(radius),
      )
      ..lineTo(host.left + radius, host.bottom)
      ..arcToPoint(
        Offset(host.left, host.bottom - radius),
        radius: Radius.circular(radius),
        clockwise: false,
      )
      ..lineTo(host.left, yTop)
      ..close();

    return path;
  }
}
