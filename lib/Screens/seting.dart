import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage> {
  // متغیر برای ذخیره نام کاربر (برای قابلیت ویرایش)
  String userName = "Sobhan";

  // متد برای نمایش دیالوگ تغییر نام
  void _editName() {
    TextEditingController controller = TextEditingController(text: userName);
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Edit Name"),
        content: TextField(
          controller: controller,
          decoration: const InputDecoration(hintText: "Enter new name"),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                userName = controller.text;
              });
              Navigator.pop(context);
            },
            child: const Text("Save"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F9FB), // رنگ پس‌زمینه کلی صفحه
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // -------------------------
              // 1. Top Yellow Card
              // -------------------------
              Container(
                height: 180,
                width: double.infinity,
                decoration: BoxDecoration(
                  color: const Color(
                    0xFFFFD143,
                  ), // این رنگ به عنوان fallback نمایش داده می‌شود
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.orange.withOpacity(0.2),
                      blurRadius: 20,
                      offset: const Offset(0, 10),
                    ),
                  ],
                  image: const DecorationImage(
                    image: AssetImage('assets/SVG/backz.png'), // مسیر عکس PNG
                    fit: BoxFit.cover, // یا BoxFit.fill برای پر کردن کامل
                    alignment: Alignment.center, // تراز وسط
                  ),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: const [
                      Text(
                        "Title :",
                        style: TextStyle(
                          fontFamily: 'Nunito', // فونت دلخواه

                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                          color: Color(0xFF333333),
                        ),
                      ),
                      SizedBox(height: 8),
                      Text(
                        "This is a title",
                        style: TextStyle(
                          fontFamily: 'Nunito', // فونت دلخواه

                          fontSize: 25,
                          fontWeight: FontWeight.w800,
                          color: Color(0xFF1D1D1D),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // -------------------------
              // 2. Profile Section (Green)
              // -------------------------
              Container(
                padding: const EdgeInsets.all(25),
                decoration: BoxDecoration(
                  color: const Color(0xFF22A45D), // رنگ سبز
                  borderRadius: BorderRadius.circular(24),
                  boxShadow: [
                    BoxShadow(
                      color: const Color(0xFF22A45D).withOpacity(0.3),
                      blurRadius: 15,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Row(
                  children: [
                    // آواتار (عکس پروفایل)
                    // آواتار (عکس پروفایل)
                    Container(
                      width: 70,
                      height: 70,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white, width: 2),
                        image: const DecorationImage(
                          // استفاده از AssetImage به جای NetworkImage
                          image: AssetImage("assets/SVG/Ava2.png"),
                          fit: BoxFit.cover,
                        ),
                      ),
                    ),
                    const SizedBox(width: 15),
                    // نام و تاریخ عضویت
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            userName, // استفاده از متغیر نام
                            style: const TextStyle(
                              fontFamily: 'Nunito', // فونت دلخواه

                              color: Colors.white,
                              fontSize: 25,
                              fontWeight: FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 4),
                          const Text(
                            "Joined Oct 2017",
                            style: TextStyle(
                              fontFamily: 'Nunito', // فونت دلخواه
                              fontWeight: FontWeight.w400,

                              color: Colors.white70,
                              fontSize: 15,
                            ),
                          ),
                        ],
                      ),
                    ),
                    // دکمه ویرایش (Edit Icon)
                    InkWell(
                      onTap: _editName,
                      child: Container(
                        padding: const EdgeInsets.all(8.5),
                        decoration: BoxDecoration(
                          color: Colors.white.withOpacity(0.3),
                          shape: BoxShape.circle,
                        ),
                        child: Image.asset(
                          'assets/SVG/Pen.png',
                          width: 24,
                          height: 24,
                          color: Colors.white, // برای تغییر رنگ عکس
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 30),

              // -------------------------
              // 3. List Items
              // -------------------------
              // آیتم اول: Subscription
              SettingItem(
                title: "Subscription",
                subtitle: "(12 Days)",
                subtitleColor: Colors.orange,
                // به جای IconData می‌توانید مسیر عکس PNG بدهید
                iconWidget: const Icon(
                  Icons.star_rounded,
                  color: Color(0xFF22A45D),
                  size: 32,
                ),
                onTap: () {},
              ),

              // آیتم دوم: Theme
              SettingItem(
                title: "Theme - Light",
                iconWidget: const Icon(
                  Icons.nightlight,
                  color: Color(0xFF22A45D),
                  size: 32,
                ),
                onTap: () {},
              ),

              // آیتم سوم: Support
              SettingItem(
                title: "Support",
                iconWidget: const Icon(
                  Icons.headset,
                  color: Color(0xFF22A45D),
                  size: 32,
                ),
                onTap: () {},
              ),

              // آیتم چهارم: Hotline
              SettingItem(
                title: "Hotline",
                iconWidget: const Icon(
                  Icons.phone_in_talk,
                  color: Color(0xFF22A45D),
                  size: 32,
                ),
                onTap: () {},
              ),

              // آیتم پنجم: Terms
              SettingItem(
                title: "Terms and Conditions",
                iconWidget: const Icon(
                  Icons.error,
                  color: Color(0xFF22A45D),
                  size: 32,
                ),
                onTap: () {},
              ),

              const SizedBox(height: 20),

              // آیتم آخر: Logout (با استایل قرمز)
              SettingItem(
                title: "Logout",
                isLogout: true,
                iconWidget: Image.asset(
                  'assets/SVG/logout.png',
                  width: 25, // اندازه عرض
                  color: Colors.redAccent, // رنگ قرمز (اختیاری)
                ),
                onTap: () {},
              ),
              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }
}

// ------------------------------------------------
// ویجت سفارشی برای هر سطر تنظیمات (Reusable Widget)
// ------------------------------------------------
// ------------------------------------------------
// ویجت سفارشی برای هر سطر تنظیمات (Reusable Widget)
// ------------------------------------------------
class SettingItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color? subtitleColor;
  final Widget iconWidget; // برای قرار دادن Image.asset یا Icon
  final VoidCallback onTap;
  final bool isLogout;

  const SettingItem({
    super.key,
    required this.title,
    required this.iconWidget,
    required this.onTap,
    this.subtitle,
    this.subtitleColor,
    this.isLogout = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 22),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        boxShadow: isLogout
            ? [
                // سایه قرمز برای Logout
                BoxShadow(
                  color: Colors.redAccent.withOpacity(0.3),
                  spreadRadius: 0,
                  blurRadius: 2,
                  offset: const Offset(0, 3),
                ),
                BoxShadow(
                  color: Colors.red.withOpacity(0.3),
                  spreadRadius: 1,
                  blurRadius: 2,
                  offset: const Offset(0, 3),
                ),
              ]
            : [
                // سایه خاکستری برای آیتم‌های عادی
                BoxShadow(
                  color: Colors.grey.withOpacity(0.3),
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
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 22),
            child: Row(
              children: [
                // آیکون سمت چپ (PNG یا Icon)
                iconWidget,

                const SizedBox(width: 16),

                // متن وسط
                Expanded(
                  child: RichText(
                    text: TextSpan(
                      text: title,
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                        color: isLogout
                            ? Colors
                                  .redAccent // متن قرمز برای Logout
                            : const Color(0xFF333333),
                        fontFamily: 'Nunito', // فونت دلخواه
                      ),
                      children: [
                        if (subtitle != null)
                          TextSpan(
                            text: " $subtitle",
                            style: TextStyle(
                              color: subtitleColor ?? Colors.grey,
                              fontWeight: FontWeight.normal,
                            ),
                          ),
                      ],
                    ),
                  ),
                ),

                // فلش سمت راست
                Icon(
                  Icons.arrow_forward_ios_rounded,
                  size: 20,
                  color: isLogout
                      ? Colors
                            .redAccent // فلش قرمز برای Logout
                      : const Color(0xFF333333),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
