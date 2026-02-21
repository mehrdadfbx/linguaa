// ignore_for_file: use_build_context_synchronously, avoid_print

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:lingua/Profile_screen/EditProfileScreen.dart';
import 'package:lingua/Profile_screen/Streak%20Calendar.dart';
import 'package:lingua/Profile_screen/Subscription.dart';
import 'package:lingua/Profile_screen/UserProvider%20.dart';
import 'package:lingua/Profile_screen/avatar_provider.dart';
import 'package:lingua/Profile_screen/setting_screen.dart';
import 'package:lingua/constants/app_colors.dart';
import 'package:provider/provider.dart';
import 'package:url_launcher/url_launcher.dart';
import 'package:awesome_snackbar_content/awesome_snackbar_content.dart';

class ProfilesPage extends StatefulWidget {
  const ProfilesPage({super.key});

  @override
  State<ProfilesPage> createState() => _ProfilesPageState();
}

class _ProfilesPageState extends State<ProfilesPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  static const List<String> avatars = [
    'assets/SVG/Ava1.png',
    'assets/SVG/Ava6.png',
    'assets/SVG/Ava2.png',
    'assets/SVG/Ava3.png',
    'assets/SVG/Ava4.png',
    'assets/SVG/Ava5.png',
  ];
  // داده‌های فرضی برای ۳ کارت بالایی
  final List<String> titles = [
    "This is a title 1",
    "This is a title 2",
    "This is a title 3",
  ];

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double screenWidth = screenSize.width;
    final double screenHeight = screenSize.height;
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              const SizedBox(height: 15),
              _buildTopSlider(),

              const SizedBox(height: 15),

              _buildProfileCard(context),

              const SizedBox(height: 15),

              _buildStreakCard(context),

              const SizedBox(height: 15),

              _buildActionList(context, screenWidth, screenHeight),
              const SizedBox(height: 0),

              _buildLogoutButton(screenWidth, screenHeight),
              const SizedBox(height: 30),
            ],
          ),
        ),
      ),
    );
  }

  // بخش اسلایدر بالایی
  Widget _buildTopSlider() {
    return Column(
      children: [
        SizedBox(
          height: 155,
          child: PageView.builder(
            controller: _pageController,
            onPageChanged: (int page) {
              setState(() => _currentPage = page);
            },
            itemCount: titles.length,
            itemBuilder: (context, index) {
              return Container(
                margin: const EdgeInsets.symmetric(horizontal: 20),
                decoration: BoxDecoration(
                  color: const Color(0xFFFFD143),
                  borderRadius: BorderRadius.circular(25),
                ),
                child: Stack(
                  children: [
                    // تصویر پس‌زمینه کارت (کاراکتر و کوه‌ها)
                    Positioned(
                      right: 10,
                      bottom: 0,
                      child: Image.asset('assets/SVG/backz.png', height: 140),
                    ),
                    Padding(
                      padding: const EdgeInsets.all(25.0),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            "Title :",
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          Text(
                            titles[index],
                            style: const TextStyle(
                              fontSize: 24,
                              fontWeight: FontWeight.w700,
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
        ),
        const SizedBox(height: 10),
        // نشانگر صفحات (Dots)
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(titles.length, (index) => _buildDot(index)),
        ),
      ],
    );
  }

  Widget _buildDot(int index) {
    return Container(
      height: 8,
      width: 8,
      margin: const EdgeInsets.symmetric(horizontal: 3),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == index
            ? Colors.orange
            : Colors.orange.withOpacity(0.3),
      ),
    );
  }

  // کارت پروفایل سبز رنگ
  Widget _buildProfileCard(BuildContext context) {
    // گرفتن سایز صفحه
    final Size size = MediaQuery.of(context).size;
    final double screenWidth = size.width;
    final double screenHeight = size.height;

    // محاسبه مقادیر واکنش‌گرا
    final double cardMargin = screenWidth > 400 ? 22 : 20;
    final double cardPadding = screenWidth > 400 ? 20 : 15;
    final double avatarRadius = screenWidth > 400 ? 36 : 30;
    final double fontSizeTitle = screenWidth > 400 ? 18 : 16;
    final double fontSizeId = screenWidth > 400 ? 14 : 12;
    final double iconSize = screenWidth > 400 ? 34 : 32;
    final double borderRadius = screenWidth > 400 ? 24 : 24;

    return Container(
      margin: EdgeInsets.symmetric(horizontal: cardMargin),
      padding: EdgeInsets.all(cardPadding),
      decoration: BoxDecoration(
        boxShadow: [
          BoxShadow(
            color: const Color(0xFF1AA662),
            blurRadius: 0,
            spreadRadius: 0,
            offset: const Offset(0, 5),
          ),
        ],
        color: AppColors.primary700,
        borderRadius: BorderRadius.circular(borderRadius),
      ),
      child: Column(
        children: [
          // ردیف اول: آواتار و اطلاعات
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // آواتار
              Consumer<AvatarProvider>(
                builder: (context, avatarProvider, child) {
                  return Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: CircleAvatar(
                      radius: avatarRadius,
                      backgroundColor: Colors.transparent,
                      child: ClipOval(
                        child: Image.asset(
                          avatars[avatarProvider
                              .mainAvatarIndex], // مسیر صحیح آواتار
                          width: avatarRadius * 2,
                          height: avatarRadius * 2,
                          fit: BoxFit.cover,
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
                      ),
                    ),
                  );
                },
              ),
              SizedBox(width: screenWidth * 0.02),

              // اطلاعات کاربر
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // ردیف نام کاربر و آیکون
                    Row(
                      children: [
                        Expanded(
                          child: Consumer<UserProvider>(
                            builder: (context, userProvider, child) {
                              return Text(
                                userProvider.name.isNotEmpty
                                    ? userProvider.name
                                    : 'No name',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: fontSizeTitle,
                                  fontWeight: FontWeight.bold,
                                ),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              );
                            },
                          ),
                        ),
                        SizedBox(width: screenWidth * 0.02),
                        SizedBox(
                          width: iconSize,
                          height: iconSize,
                          child: GestureDetector(
                            onTap: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (context) => EditProfileScreen(),
                                ),
                              );
                            },
                            child: Image.asset(
                              'assets/SVG/Ms.png',
                              color: Colors.white,
                              errorBuilder: (context, error, stackTrace) {
                                return const Icon(
                                  Icons.verified,
                                  color: Colors.white,
                                );
                              },
                            ),
                          ),
                        ),
                      ],
                    ),

                    SizedBox(height: screenHeight * 0.000),

                    // ID با قابلیت کپی
                    _buildIdCopyWidget(context, screenWidth, fontSizeId),

                    SizedBox(height: screenHeight * 0.0001),

                    // تاریخ عضویت
                    Text(
                      "Joined Oct 2017",
                      style: TextStyle(
                        color: Colors.white.withOpacity(0.8),
                        fontSize: screenWidth > 400 ? 12 : 12,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          SizedBox(height: screenHeight * 0.012),

          // خط جداکننده
          Divider(
            color: Colors.white.withOpacity(0.3),
            thickness: 1,
            height: 1,
          ),

          SizedBox(height: screenHeight * 0.01),

          // ردیف اشتراک و progress bar
          // بعد از Divider و SizedBox(height: screenHeight * 0.01)
          GestureDetector(
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => SubscriptionScreen(), // صفحه مقصد
                ),
              );
            },
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // محتوای سمت چپ (آیکون + متن اشتراک)
                Expanded(
                  child: Row(
                    children: [
                      SizedBox(
                        width: iconSize,
                        height: iconSize,
                        child: Image.asset(
                          'assets/SVG/medalstar.png',
                          color: Colors.white,
                          errorBuilder: (context, error, stackTrace) {
                            return const Icon(Icons.star, color: Colors.white);
                          },
                        ),
                      ),
                      SizedBox(width: screenWidth * 0.02),
                      Expanded(
                        child: Text(
                          "Subscription (12 Days)",
                          style: TextStyle(
                            color: Colors.white,
                            fontFamily: 'Nunito',
                            fontWeight: FontWeight.w700,
                            fontSize: screenWidth > 400 ? 16 : 14,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(width: screenWidth * 0.02),
                const Icon(Icons.arrow_forward, color: Colors.white, size: 24),
              ],
            ),
          ),
          SizedBox(height: screenHeight * 0.02),

          ClipRRect(
            borderRadius: BorderRadius.circular(10),
            child: SizedBox(
              height: screenHeight * 0.008,
              width: double.infinity, // یا مقدار دلخواه مثل 200
              child: LinearProgressIndicator(
                value: 0.5,
                backgroundColor: Colors.white.withOpacity(0.3),
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color.fromARGB(255, 243, 218, 0),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ویجت جداگانه برای بخش ID کپی

  Widget _buildIdCopyWidget(
    BuildContext context,
    double screenWidth,
    double fontSize,
  ) {
    bool isTapped = false;

    return StatefulBuilder(
      builder: (context, setState) {
        return GestureDetector(
          onTapDown: (_) => setState(() => isTapped = true),
          onTapUp: (_) => setState(() => isTapped = false),
          onTapCancel: () => setState(() => isTapped = false),
          onTap: () async {
            await Clipboard.setData(const ClipboardData(text: "45455454"));

            // نمایش اسنک‌بار حرفه‌ای
            final snackBar = SnackBar(
              elevation: 0,
              behavior: SnackBarBehavior.floating,
              backgroundColor: Colors.transparent,
              content: AwesomeSnackbarContent(
                title: 'Copied!',
                message: 'ID copied to clipboard',
                contentType: ContentType.success,
                color: const Color.fromARGB(255, 34, 164, 92),
              ),
              duration: const Duration(seconds: 2),
            );

            ScaffoldMessenger.of(context)
              ..hideCurrentSnackBar()
              ..showSnackBar(snackBar);
          },
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 150),
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.015,
              vertical: screenWidth * 0.007,
            ),
            decoration: BoxDecoration(
              color: isTapped
                  ? const Color.fromARGB(100, 201, 255, 229)
                  : const Color.fromARGB(73, 201, 255, 229),
              borderRadius: BorderRadius.circular(5),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(
                  "ID :",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Nunito',
                  ),
                ),
                SizedBox(width: screenWidth * 0.015),
                Text(
                  "45455454",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: fontSize,
                    fontWeight: FontWeight.bold,
                    fontFamily: 'Nunito',
                  ),
                ),
                SizedBox(width: screenWidth * 0.01),
                Icon(Icons.copy, size: fontSize, color: Colors.white),
              ],
            ),
          ),
        );
      },
    );
  } // کارت استریک نارنجی

  Widget _buildStreakCard(BuildContext context) {
    // گرفتن ابعاد صفحه
    final Size size = MediaQuery.of(context).size;
    final double screenWidth = size.width;

    // محاسبه مقادیر واکنش‌گرا
    final double cardMargin = screenWidth > 400 ? 22 : 20;
    final double cardPadding = screenWidth > 400 ? 18 : 14;
    final double borderRadius = screenWidth > 400 ? 20 : 20;
    final double titleFontSize = screenWidth > 400 ? 16 : 14;
    final double spacingBetweenDays =
        screenWidth * 0.023; // فاصله پویا بین روزها

    // لیست روزهای هفته
    final List<String> weekDays = [
      "Mon",
      "Tue",
      "Wed",
      "Thu",
      "Fri",
      "Sat",
      "Sun",
    ];

    // راه‌حل ساده: استفاده از تعداد روزهای گذشته از یک تاریخ ثابت
    // این باعث می‌شود هر ۷ روز یک چرخه کامل شود
    final DateTime now = DateTime.now();

    // انتخاب یک تاریخ ثابت شروع (مثلاً ۱ ژانویه ۲۰۲۰)
    final DateTime fixedStartDate = DateTime(2020, 1, 1);

    // محاسبه تعداد روزهای گذشته از تاریخ شروع
    final int daysSinceStart = now.difference(fixedStartDate).inDays;

    // محاسبه index روز فعلی در چرخه ۷ روزه
    final int currentDayIndex = daysSinceStart % 7; // باقیمانده تقسیم بر ۷

    // محاسبه سایز مربع‌های استریک
    final double availableWidth =
        screenWidth - (2 * cardMargin) - (2 * cardPadding);
    final double totalSpacing = spacingBetweenDays * 6; // 6 فاصله بین 7 مربع
    final double dayWidth = (availableWidth - totalSpacing) / 7;
    final double dayHeight =
        dayWidth * 1.5; // ارتفاع 1.5 برابر عرض برای تناسب بهتر

    return GestureDetector(
      onTap: () {
        // هدایت به صفحه StreakCalendar
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => StreakCalendarPage()),
        );
      },
      child: Container(
        margin: EdgeInsets.symmetric(horizontal: cardMargin),
        padding: EdgeInsets.all(cardPadding),
        decoration: BoxDecoration(
          boxShadow: [
            BoxShadow(
              color: const Color(0xFFFF8B2D),
              blurRadius: 0,
              spreadRadius: 0,
              offset: const Offset(0, 5),
            ),
          ],
          color: const Color(0xFFFFAA20),
          borderRadius: BorderRadius.circular(borderRadius),
        ),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  "100-Day streak",
                  style: TextStyle(
                    color: Colors.white,
                    fontFamily: 'Nunito',
                    fontSize: titleFontSize,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios,
                  color: Colors.white,
                  size: titleFontSize * 1.1,
                ),
              ],
            ),
            SizedBox(height: screenWidth * 0.025), // فاصله پویا
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: weekDays
                  .asMap()
                  .entries
                  .map(
                    (entry) => _buildDayStreak(
                      day: entry.value,
                      isCompleted: entry.key < currentDayIndex, // روزهای گذشته
                      isToday: entry.key == currentDayIndex, // امروز
                      isFuture: entry.key > currentDayIndex, // روزهای آینده
                      containerWidth: dayWidth,
                      containerHeight: dayHeight,
                      screenWidth: screenWidth,
                    ),
                  )
                  .toList(),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildDayStreak({
    required String day,
    required bool isCompleted,
    required bool isToday,
    required bool isFuture,
    required double containerWidth,
    required double containerHeight,
    required double screenWidth,
  }) {
    // تعیین رنگ‌ها بر اساس وضعیت
    final Color textColor;
    final Color containerColor;
    final double finalContainerHeight;
    final double finalContainerWidth; // اضافه کردن متغیر برای عرض نهایی
    final List<BoxShadow> boxShadows;
    final Color? imageColor;
    final double fontSize;

    if (isToday) {
      // امروز - بزرگ‌تر و رنگی
      textColor = Colors.black;
      containerColor = Colors.white;
      finalContainerHeight = containerHeight * 1.38; // 20% بزرگتر در ارتفاع
      finalContainerWidth =
          containerWidth *
          1.5; // 30% بزرگتر در عرض (می‌توانید مقدار را تغییر دهید)
      boxShadows = [
        BoxShadow(
          color: const Color(0xFFFF8B2D),
          blurRadius: 0,
          spreadRadius: 0,
          offset: const Offset(0, 3),
        ),
      ];
      imageColor = null;
      fontSize = screenWidth > 400 ? 14 : 12;
    } else if (isCompleted) {
      // روزهای گذشته که استریک دریافت شده - رنگی
      textColor = Colors.black;
      containerColor = Colors.white;
      finalContainerHeight = containerHeight;
      finalContainerWidth = containerWidth;
      boxShadows = [
        BoxShadow(
          color: const Color(0xFFFF8B2D),
          blurRadius: 0,
          spreadRadius: 0,
          offset: const Offset(0, 3),
        ),
      ];
      imageColor = null;
      fontSize = screenWidth > 400 ? 13 : 11;
    } else {
      // روزهای آینده که هنوز استریک دریافت نشده - خاکستری
      textColor = Colors.grey[400]!;
      containerColor = Colors.white;
      finalContainerHeight = containerHeight;
      finalContainerWidth = containerWidth;
      boxShadows = [
        BoxShadow(
          color: const Color(0xFFEAEEED),
          blurRadius: 0,
          spreadRadius: 0,
          offset: const Offset(0, 3),
        ),
      ];
      imageColor = const Color.fromARGB(255, 149, 149, 149).withOpacity(0.3);
      fontSize = screenWidth > 400 ? 13 : 11;
    }

    return Container(
      height: finalContainerHeight,
      width: finalContainerWidth, // استفاده از عرض نهایی
      padding: EdgeInsets.all(finalContainerWidth * 0.05), // padding پویا
      decoration: BoxDecoration(
        color: containerColor,
        borderRadius: BorderRadius.circular(
          finalContainerWidth * 0.2,
        ), // radius پویا
        boxShadow: boxShadows,
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          SizedBox(height: finalContainerHeight * 0.05),
          imageColor != null
              ? ColorFiltered(
                  colorFilter: ColorFilter.mode(imageColor, BlendMode.modulate),
                  child: Image.asset(
                    'assets/SVG/Streak.png',
                    width: finalContainerWidth * 0.6,
                    height: finalContainerWidth * 0.6,
                  ),
                )
              : Image.asset(
                  'assets/SVG/Streak.png',
                  width: finalContainerWidth * 0.6,
                  height: finalContainerWidth * 0.6,
                ),
          SizedBox(height: finalContainerHeight * 0.1),
          Text(
            day,
            style: TextStyle(fontSize: fontSize, color: textColor),
          ),
        ],
      ),
    );
  }

  // لیست آیتم‌ها (Settings, Support و ایمیل/تلگرام)
  // 4. لیست آیتم‌ها با استایل جدید و منوی کشویی ساپورت
  Widget _buildActionList(
    BuildContext context,
    double screenWidth,
    double screenHeight,
  ) {
    return Column(
      children: [
        _buildSupportAccordion(context, screenWidth, screenHeight),

        // آیتم تنظیمات (تک دکمه)
        _buildStyledItem(
          screenWidth: screenWidth,
          screenHeight: screenHeight,
          imagePath: 'assets/SVG/setting.png', // مسیر عکس settings
          iconColor: const Color(0xFF22A45D),
          title: "Settings",
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (context) => const SettingsScreen()),
            );
          },
        ),
        _buildStyledItem(
          screenWidth: screenWidth,
          screenHeight: screenHeight,
          imagePath: 'assets/SVG/Addfriends.png', // مسیر عکس add friends
          iconColor: const Color(0xFF22A45D),
          title: "Add friends",
          onTap: () {
            // اکشن تنظیمات
          },
        ),
      ],
    );
  }

  // ویجت برای آیتم‌های تکی (مثل Settings) با استایل Logout
  Widget _buildStyledItem({
    required double screenWidth,
    required double screenHeight,
    required String imagePath,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(
        bottom: screenHeight * 0.02,
        top: screenHeight * 0.0,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        color: const Color(0xFFFFFFFF),
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05,
              vertical: screenHeight * 0.02,
            ),
            child: Row(
              children: [
                // جایگزینی Icon با Image.asset
                SizedBox(
                  width: 28,
                  height: 28,
                  child: Image.asset(
                    imagePath,
                    color: iconColor, // اعمال رنگ به عکس
                    errorBuilder: (context, error, stackTrace) {
                      // اگر عکس پیدا نشد، آیکون جایگزین نمایش داده شود
                      return Icon(
                        Icons.settings, // یا هر آیکون پیش‌فرض دیگر
                        color: iconColor,
                        size: 24,
                      );
                    },
                  ),
                ),
                SizedBox(width: screenWidth * 0.04),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Color(0xFF333333),
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
                const Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18,
                  color: Color(0xFF333333),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  // ویجت مخصوص پشتیبانی (Support) که باز می‌شود
  // تابع بهبود یافته که هم از آیکون و هم از عکس پشتیبانی می‌کند
  // تغییر تابع برای دریافت context
  Future<void> _handleItemTap(BuildContext context, String text) async {
    print('Tapped on: $text');

    try {
      late Uri uri;

      if (text.contains("gmail.com") ||
          text.contains("@") && text.contains(".")) {
        // ایمیل
        final email = text.trim();
        uri = Uri(scheme: 'mailto', path: email);
      } else if (text.startsWith("@")) {
        // تلگرام
        final username = text.substring(1).trim();
        uri = Uri.parse('https://t.me/$username');
        // اگر می‌خوای مستقیم تلگرام باز بشه (بهتر در اکثر موارد)
        // uri = Uri.parse('tg://resolve?domain=$username');
      } else {
        print('نوع لینک پشتیبانی نمی‌شود: $text');
        return;
      }

      if (await canLaunchUrl(uri)) {
        await launchUrl(
          uri,
          mode: LaunchMode.externalApplication, // خیلی مهم برای اپ‌های خارجی
        );
      } else {
        String message = uri.scheme == 'mailto'
            ? 'برنامه ایمیل نصب نیست یا قابل دسترسی نیست'
            : 'تلگرام نصب نیست یا لینک باز نمی‌شود';

        if (!context.mounted) return;
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(message)));
      }
    } catch (e) {
      print('Error launching: $e');
      if (!context.mounted) return;
      ScaffoldMessenger.of(
        context,
      ).showSnackBar(SnackBar(content: Text('خطا: $e')));
    }
  }

  Widget _buildSubItem({
    required BuildContext context,
    IconData? icon,
    String? imagePath,
    required String text,
    Color? iconColor,
    double iconSize = 28,
  }) {
    assert(
      icon != null || imagePath != null,
      'Either icon or imagePath must be provided',
    );

    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 30),
      leading: Container(
        padding: const EdgeInsets.all(0),
        child: imagePath != null
            ? Image.asset(
                imagePath,
                width: iconSize,
                height: iconSize,
                color: iconColor,
              )
            : Icon(icon!, color: iconColor, size: iconSize),
      ),
      title: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w300,
          color: const Color.fromARGB(255, 7, 7, 7),
        ),
      ),
      onTap: () {
        _handleItemTap(context, text);
      },
    );
  }

  // استفاده در تابع اصلی
  Widget _buildSupportAccordion(
    BuildContext context,
    double screenWidth,
    double screenHeight,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02, left: 20, right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
            spreadRadius: 0,
            blurRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Theme(
        data: Theme.of(context).copyWith(
          dividerColor: Colors.transparent,
          splashColor: Colors.transparent,
          highlightColor: Colors.transparent,
        ),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: screenHeight * 0.002,
          ),
          leading: Image.asset(
            'assets/SVG/headphone.png',
            width: 28,
            height: 28,
            color: const Color(0xFF22A45D),
          ),
          title: const Text(
            "Support",
            style: TextStyle(
              fontSize: 14,
              fontWeight: FontWeight.w500,
              color: Color(0xFF333333),
              fontFamily: 'Nunito',
            ),
          ),
          iconColor: const Color(0xFF333333),
          collapsedIconColor: const Color(0xFF333333),
          splashColor: Colors.transparent,
          children: [
            // خط خاکستری بالای آیتم‌ها
            Container(
              margin: const EdgeInsets.symmetric(horizontal: 30),
              height: 1,
              color: Colors.grey[300],
            ),
            const SizedBox(height: 8),

            _buildSubItem(
              context: context,
              imagePath: 'assets/SVG/Google.png',
              text: "uisgimini@gmail.com",
            ),

            _buildSubItem(
              context: context,
              imagePath: 'assets/SVG/Telegram.png',
              text: "@sobhangt",
            ),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  Widget _buildLogoutButton(double screenWidth, double screenHeight) {
    return Container(
      margin: EdgeInsets.only(
        bottom: 22,
        top: screenHeight * 0.0,
        left: 20,
        right: 20,
      ),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 252, 231, 231),
        borderRadius: BorderRadius.circular(20), // مقدار ثابت مناسب
        boxShadow: [
          BoxShadow(
            color: Colors.red.withOpacity(0.9),
            spreadRadius: 0,
            blurRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          borderRadius: BorderRadius.circular(20), // مقدار ثابت مناسب
          onTap: () {
            print('Logout tapped');
          },
          child: Padding(
            padding: EdgeInsets.symmetric(
              horizontal: screenWidth * 0.05, // این درست است
              vertical: screenHeight * 0.02, // این درست است
            ),
            child: Row(
              children: [
                Image.asset(
                  'assets/SVG/logout.png', // مسیر عکس PNG
                  width: 28, // عرض
                  height: 28, // ارتفاع
                  color: Colors.redAccent, // رنگ قرمز
                ),

                SizedBox(width: screenWidth * 0.04), // این درست است
                Expanded(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      fontSize: 14, // مقدار ثابت مناسب
                      fontWeight: FontWeight.w500,
                      color: Colors.redAccent,
                      fontFamily: 'Nunito',
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 18, // مقدار ثابت مناسب
                  color: Colors.redAccent,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
