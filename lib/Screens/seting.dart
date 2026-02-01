import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  final PageController _pageController = PageController();
  int _currentPage = 0;
  String userName = "sobhan keshavarz";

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
              const SizedBox(height: 20),
              // 1. Top Slider (Yellow Cards)
              _buildTopSlider(),

              const SizedBox(height: 20),

              // 2. Profile Section (Green Card)
              _buildProfileCard(),

              const SizedBox(height: 15),

              // 3. 100-Day Streak (Orange Card)
              _buildStreakCard(),

              const SizedBox(height: 15),

              // 4. Action List Items (Settings, Support, etc.)
              _buildActionList(context, screenWidth, screenHeight),
              const SizedBox(height: 15),

              // 5. Logout Button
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
          height: 180,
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
                              fontSize: 26,
                              fontWeight: FontWeight.w900,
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
      margin: const EdgeInsets.symmetric(horizontal: 4),
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: _currentPage == index
            ? Colors.orange
            : Colors.orange.withOpacity(0.3),
      ),
    );
  }

  // کارت پروفایل سبز رنگ
  Widget _buildProfileCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF22A45D),
        borderRadius: BorderRadius.circular(25),
      ),
      child: Column(
        children: [
          Row(
            children: [
              const CircleAvatar(
                radius: 35,
                backgroundImage: AssetImage("assets/SVG/Ava2.png"),
              ),
              const SizedBox(width: 15),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            userName,
                            style: const TextStyle(
                              color: Colors.white,
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                        const SizedBox(width: 10),
                        Container(
                          padding: const EdgeInsets.all(6),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: const Icon(
                            Icons.edit,
                            color: Colors.white,
                            size: 24,
                          ),
                        ),
                      ],
                    ),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 8,
                        vertical: 3,
                      ),
                      decoration: BoxDecoration(
                        color: const Color.fromARGB(
                          73,
                          201,
                          255,
                          229,
                        ), // سبز تیره‌تر از پس‌زمینه
                        borderRadius: BorderRadius.circular(5),
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          const Text(
                            "ID :",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Nunito',
                            ),
                          ),
                          const SizedBox(width: 6),
                          const Text(
                            "@sobhanke",
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 16,
                              fontWeight: FontWeight.bold,
                              fontFamily: 'Nunito',
                            ),
                          ),
                          const SizedBox(width: 4),
                          Container(
                            padding: const EdgeInsets.all(2),
                            decoration: BoxDecoration(
                              color: Colors.white.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(4),
                            ),
                            child: const Icon(
                              Icons.description,
                              size: 12,
                              color: Colors.white,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const Text(
                      "Joined Oct 2017",
                      style: TextStyle(color: Colors.white70, fontSize: 14),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          Divider(
            color: Colors.white.withOpacity(0.3), // خاکستری روشن
            thickness: 1,
            height: 1,
            indent: 10,
            endIndent: 10,
          ),
          const SizedBox(height: 20),
          Row(
            children: const [
              Icon(Icons.stars, color: Colors.white, size: 24),
              SizedBox(width: 8),
              Text(
                "Subscription (12 Days)",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontWeight: FontWeight.w700,
                  fontSize: 20,
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          LinearProgressIndicator(
            value: 0.6,
            backgroundColor: Colors.white.withOpacity(0.3),
            color: Colors.yellow,
            minHeight: 8,
            borderRadius: BorderRadius.circular(10),
          ),
        ],
      ),
    );
  }

  // کارت استریک نارنجی
  Widget _buildStreakCard() {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 255, 175, 55),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: const [
              Text(
                "100-Day streak",
                style: TextStyle(
                  color: Colors.white,
                  fontFamily: 'Nunito',
                  fontSize: 16,
                  fontWeight: FontWeight.w700,
                ),
              ),
              Icon(Icons.arrow_forward_ios, color: Colors.white, size: 16),
            ],
          ),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              "Mon",
              "Tue",
              "Wed",
              "Thu",
              "Fri",
              "Sat",
              "Sun",
            ].map((day) => _buildDayStreak(day)).toList(),
          ),
        ],
      ),
    );
  }

  Widget _buildDayStreak(String day) {
    return Container(
      height: 63,
      width: 43,
      padding: const EdgeInsets.all(2),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Column(
        children: [
          SizedBox(height: 7),
          const Icon(
            Icons.local_fire_department,
            color: Colors.orange,
            size: 20,
          ),
          SizedBox(height: 7),

          Text(
            day,
            style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold),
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
          icon: Icons.settings,
          iconColor: const Color(0xFF22A45D),
          title: "Settings",
          onTap: () {
            // اکشن تنظیمات
          },
        ),
        _buildStyledItem(
          screenWidth: screenWidth,
          screenHeight: screenHeight,
          icon: Icons.settings,
          iconColor: const Color(0xFF22A45D),
          title: "Add friends",
          onTap: () {
            // اکشن تنظیمات
          },
        ),
        // آیتم پشتیبانی (منوی کشویی)
      ],
    );
  }

  // ویجت برای آیتم‌های تکی (مثل Settings) با استایل Logout
  Widget _buildStyledItem({
    required double screenWidth,
    required double screenHeight,
    required IconData icon,
    required Color iconColor,
    required String title,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02, left: 20, right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20), // گردی مشابه Logout
        boxShadow: [
          // سایه دقیقاً مشابه Logout اما با رنگ ملایم‌تر
          BoxShadow(
            color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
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
              vertical: screenHeight * 0.025,
            ),
            child: Row(
              children: [
                Icon(icon, color: iconColor, size: 24),
                SizedBox(width: screenWidth * 0.04),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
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
  Widget _buildSupportAccordion(
    BuildContext context,
    double screenWidth,
    double screenHeight,
  ) {
    return Container(
      margin: EdgeInsets.only(bottom: screenHeight * 0.02, left: 20, right: 20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 0, 0, 0).withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Theme(
        // حذف خط‌های پیش‌فرض ExpansionTile
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          tilePadding: EdgeInsets.symmetric(
            horizontal: screenWidth * 0.05,
            vertical: 8, // پدینگ عمودی برای تراز شدن با بقیه دکمه‌ها
          ),
          leading: const Icon(
            Icons.headset_mic,
            color: Color(0xFF22A45D),
            size: 24,
          ),
          title: const Text(
            "Support",
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: Color(0xFF333333),
              fontFamily: 'Nunito',
            ),
          ),
          // آیکون فلش به صورت خودکار می‌چرخد
          iconColor: const Color(0xFF333333),
          collapsedIconColor: const Color(0xFF333333),

          children: [
            // آیتم‌های داخلی منوی کشویی
            _buildSubItem(
              Icons.email_outlined,
              "uisobhan@gmail.com",
              Colors.redAccent,
            ),
            _buildSubItem(Icons.telegram, "@sobhanke", Colors.blue),
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }

  // آیتم‌های زیرمجموعه (داخل منوی کشویی)
  Widget _buildSubItem(IconData icon, String text, Color iconColor) {
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 30),
      leading: Container(
        padding: const EdgeInsets.all(8),
        decoration: BoxDecoration(
          color: iconColor.withOpacity(0.1),
          shape: BoxShape.circle,
        ),
        child: Icon(icon, color: iconColor, size: 20),
      ),
      title: Text(
        text,
        style: TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.w600,
          color: Colors.grey[800],
        ),
      ),
      trailing: const Icon(Icons.copy, size: 16, color: Colors.grey),
      onTap: () {
        // کپی کردن متن یا باز کردن لینک
      },
    );
  } // اضافه کردن این متد به کلاس _SettingsPageState (می‌توانید بعد از _buildSubItem قرار دهید)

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
            color: Colors.red.withOpacity(0.5),
            spreadRadius: 1,
            blurRadius: 2,
            offset: const Offset(0, 3),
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
              vertical: screenHeight * 0.025, // این درست است
            ),
            child: Row(
              children: [
                Icon(
                  Icons.logout,
                  size: 24, // مقدار ثابت مناسب
                  color: Colors.redAccent,
                ),

                SizedBox(width: screenWidth * 0.04), // این درست است
                Expanded(
                  child: Text(
                    "Logout",
                    style: TextStyle(
                      fontSize: 16, // مقدار ثابت مناسب
                      fontWeight: FontWeight.bold,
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
