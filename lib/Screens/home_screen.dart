import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

// --- COLOR CONSTANTS ---
const Color kPrimaryGreen = Color(0xFF38B284);
const Color kAccentYellow = Color(0xFFFDCB61);
const Color kBackgroundGray = Color(0xFFF4F5F9);
const Color kLightGreen = Color(0xFFE5F5EF);
const Color kDarkText = Color(0xFF333333);
const Color kLightText = Color(0xFF999999);

// --- WIDGETS ---

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  // لیست صفحات مختلف (می‌توانید هر کدام را با صفحه‌های واقعی جایگزین کنید)
  final List<Widget> _pages = [
    _HomeContent(), // محتوای اصلی صفحه خانه
    const Center(child: Text("قورباغه")),
    const Center(child: Text("آموزش")),
    const Center(child: Text("مسیر")),
    const Center(child: Text("ربات")),
  ];

  void _onItemTapped(int index) {
    setState(() => _selectedIndex = index);
  }

  void _onFabPressed() => _onItemTapped(0);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      backgroundColor: Color(0xFFF3F6F4),
      body: _pages[_selectedIndex],

      // استفاده از FloatingActionButton مرکزی
      floatingActionButton: Container(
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
          child: const Icon(Icons.home_outlined, size: 30, color: Colors.white),
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,

      // استفاده از نویگیشن بار سفارشی
      bottomNavigationBar: Container(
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
              height: 70,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Expanded(child: _buildNav('brand-github-copilot', 1)),
                  Expanded(child: _buildNav('school', 2)),
                  const SizedBox(width: 60),
                  Expanded(child: _buildNav('directions', 3)),
                  Expanded(child: _buildNav('Profile1', 4)),
                ],
              ),
            ),
          ),
        ),
      ),

      // دکمه شناور وسط
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            currentIndex = 2;
          });
        },
        backgroundColor: Colors.orange,
        foregroundColor: Colors.white,
        elevation: 5,
        shape: CircleBorder(),
        child: Icon(Icons.home_filled, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  // ویجت برای آیتم‌های ناوبری
  // ویجت برای آیتم‌های ناوبری
  Widget _buildNavItem(int index, IconData icon, String label) {
    return InkWell(
      onTap: () {
        setState(() {
          currentIndex = index;
        });

        // اگر روی پارک کلیک شد، به صفحه پارک برو
        if (index == 4) {
          // index 4 مربوط به پارک است
          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => const ParkScreen()),
          );
        }
      },
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: currentIndex == index ? Colors.orange : Colors.grey[400],
            size: 24,
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: currentIndex == index ? Colors.orange : Colors.grey[400],
            ),
          ),
      ],
    );
  }
}

// ویجت محتوای اصلی صفحه خانه (همان HomePage قبلی)
class _HomeContent extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF3F6F4),
      appBar: _buildAppBar(),
      body: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: <Widget>[
            // 1. Daily Streak/Calendar Row
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: _DailyStreakRow(),
            ),
            const SizedBox(height: 24),

            // 2. Courses Section
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: Row(
                children: [
                  // آیکون SVG
                  SvgPicture.asset(
                    'assets/SVG/books.svg', // مسیر فایل SVG
                    width: 24,
                    height: 24,
                  ),
                  const SizedBox(width: 8), // فاصله بین آیکون و متن
                  // متن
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
            const SizedBox(height: 12),
            const _CoursesGrid(),
            const SizedBox(height: 24),

            // 3. Focus/Banner Ad (Wdz)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: _FocusBanner(),
            ),
            const SizedBox(height: 24),

            // 4. Main Course Card (A1-C1)
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: _MainCourseCard(),
            ),
            const SizedBox(height: 24),

            // 5. Daily Magazine
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: Text(
                'Daily Magazine',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: kDarkText,
                ),
              ),
            ),
            const SizedBox(height: 12),
            const Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.0),
              child: _DailyMagazineCard(),
            ),
            SizedBox(height: 150),
          ],
        ),
      ),
    );
  }

  // Helper method for the custom AppBar
  PreferredSizeWidget _buildAppBar() {
    return AppBar(
      backgroundColor: Color(0xFFF3F6F4),
      elevation: 0,
      toolbarHeight: 90,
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
              'assets/SVG/Profile.svg', // آدرس فایل SVG
              width: 30, // سایز دلخواه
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
      actions: [
        // Notification Bell
        Container(
          margin: const EdgeInsets.only(right: 16),
          child: const Icon(
            Icons.notifications_none,
            color: kDarkText,
            size: 28,
          ),
        ),
      ],
      leading: const Padding(
        padding: EdgeInsets.only(left: 16.0),
        child: Icon(Icons.menu, color: kDarkText, size: 28),
      ),
    );
  }
}

// باقی ویجت‌های فرعی بدون تغییر (همانند قبلی)
// 1. Daily Streak/Calendar Row Widget
class _DailyStreakRow extends StatelessWidget {
  const _DailyStreakRow();

  Widget _buildDayItem(String day, bool isChecked, bool isToday, String badge) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 3),
      child: Column(
        children: [
          Container(
            width: 50,
            height: 75,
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
                        horizontal: 3,
                        vertical: 1,
                      ),
                      decoration: BoxDecoration(
                        color: kAccentYellow,
                        borderRadius: BorderRadius.circular(4),
                      ),
                      child: Text(
                        badge,
                        style: const TextStyle(
                          fontSize: 8,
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
    // تاریخ امروز
    final today = DateTime.now();
    final persianMonth = getPersianMonthName(today.month);
    final persianDay = today.day.toString();

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 5),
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

              Container(
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 7,
                ),
                decoration: BoxDecoration(
                  color: const Color.fromARGB(
                    255,
                    255,
                    203,
                    90,
                  ).withOpacity(0.1),
                  borderRadius: BorderRadius.circular(28),
                  border: Border.all(color: kAccentYellow, width: 2),
                ),
                child: Row(
                  children: [
                    SvgPicture.asset(
                      'assets/SVG/Streak.svg',
                      width: 20,
                      height: 20,
                      color: Colors.orange,
                    ),
                    SizedBox(width: 6),
                    const Text(
                      '36',
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: kDarkText,
                      ),
                    ),
                    const SizedBox(width: 6),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: kAccentYellow,
                        shape: BoxShape.circle,
                      ),
                      child: SvgPicture.asset(
                        'assets/SVG/plus.svg',
                        width: 20,
                        height: 20,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          const SizedBox(height: 16),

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

// تابع کمکی برای نام ماه فارسی (می‌توانید تکمیلش کنید)
String getPersianMonthName(int month) {
  final persianMonths = [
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
    return Column(
      children: [
        Container(
          width: 80, // عرض بیشتر برای متن
          height: 80, // ارتفاع بیشتر برای متن و ایکون
          decoration: BoxDecoration(
            color: Color(0xFFDFFBEC),
            borderRadius: BorderRadius.circular(15),
            border: Border.all(color: kPrimaryGreen, width: 1.5),
          ),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              // ایکون SVG
              Padding(
                padding: const EdgeInsets.all(8.0),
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
                    fontSize: 12,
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
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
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
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: [
                _buildCourseIcon('General', 'general'),
                const SizedBox(width: 12),
                _buildCourseIcon('Travel', 'Travel'),
                const SizedBox(width: 12),
                _buildCourseIcon('Business', 'Job'),
                const SizedBox(width: 12),
                _buildCourseIcon('IELTS', 'Brain'),
                const SizedBox(width: 12),
                _buildCourseIcon('TOFEL', 'Headphone'),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// 3. Focus/Banner Ad (Wdz) Widget
class _FocusBanner extends StatelessWidget {
  const _FocusBanner();

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 180,

      child: Stack(
        children: [
          // عکس SVG در پس‌زمینه (کاور کامل)
          Positioned.fill(
            child: SvgPicture.asset(
              'assets/SVG/Section.svg', // مسیر فایل SVG
              fit: BoxFit.cover,
            ),
          ),

          // محتوای اصلی در وسط
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // لوگو یا آیکون SVG در بالای متن

                // متن اصلی
                const Text(
                  'Wdz',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                    letterSpacing: 1.5,
                  ),
                ),
                const SizedBox(height: 8),

                // متن فرعی
                const Text(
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
  }
}

// 4. Main Course Card (A1-C1) Widget
class _MainCourseCard extends StatelessWidget {
  const _MainCourseCard();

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
          Container(
            width: 80,
            height: 80,
            decoration: BoxDecoration(
              color: const Color(0xFF5A94FF),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Icon(Icons.person, color: Colors.white, size: 40),
          ),
          const SizedBox(width: 15),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  'A1-C1',
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: kDarkText,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  '19/46 lessons',
                  style: TextStyle(fontSize: 14, color: kLightText),
                ),
              ],
            ),
          ),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
            decoration: BoxDecoration(
              color: kPrimaryGreen,
              borderRadius: BorderRadius.circular(15),
            ),
            child: const Row(
              children: [
                Text(
                  'Start Course',
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(width: 5),
                Icon(Icons.play_arrow, color: Colors.white, size: 20),
              ],
            ),
          ),
        ],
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
              color: Color(0xFFB39F80),
              size: 30,
            ),
          ),
        ],
      ),
    );
  }
}

// کلاس SmoothDeepNotch را از فایل custom_nav_bar_screen.dart کپی کنید
class SmoothDeepNotch extends NotchedShape {
  final double radius;

  const SmoothDeepNotch({this.radius = 30});

  @override
  Path getOuterPath(Rect host, Rect? guest) {
    if (guest == null) {
      return Path()
        ..addRRect(RRect.fromRectAndRadius(host, Radius.circular(radius)));
    }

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
      ..cubicTo(
        xStart + 30,
        yTop,
        notchCenterX - 30,
        yBottom,
        notchCenterX,
        yBottom,
      )
      ..cubicTo(notchCenterX + 30, yBottom, xEnd - 30, yTop, xEnd, yTop)
      ..lineTo(host.right, yTop)
      ..lineTo(host.right, host.bottom)
      ..lineTo(host.left, host.bottom)
      ..close();

    return path;
  }
}
