import 'package:flutter/material.dart';

class SettingsPage extends StatefulWidget {
  const SettingsPage({super.key});

  @override
  State<SettingsPage> createState() => _SettingsPageState();
}

class _SettingsPageState extends State<SettingsPage>
    with SingleTickerProviderStateMixin {
  // متغیر برای ذخیره نام کاربر
  String userName = "Sobhan";

  // لیستی برای ذخیره وضعیت انیمیشن هر آیتم
  late List<bool> _itemVisible;

  @override
  void initState() {
    super.initState();

    // تعداد کل آیتم‌های صفحه (8 آیتم)
    _itemVisible = List<bool>.filled(8, false);

    // شروع انیمیشن‌ها با تاخیر
    _startAnimations();
  }

  // متد برای شروع انیمیشن آیتم‌ها با تاخیر
  void _startAnimations() {
    Future.delayed(const Duration(milliseconds: 100), () {
      // فعال کردن انیمیشن برای هر آیتم با تاخیر مرحله‌ای
      for (int i = 0; i < _itemVisible.length; i++) {
        Future.delayed(Duration(milliseconds: 80 * i), () {
          if (mounted) {
            setState(() {
              _itemVisible[i] = true;
            });
          }
        });
      }
    });
  }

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
      backgroundColor: const Color(0xFFF7F9FB),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Column(
            children: [
              // -------------------------
              // 1. Top Yellow Card
              // -------------------------
              _buildAnimatedItem(
                index: 0,
                child: Container(
                  height: 180,
                  width: double.infinity,
                  decoration: BoxDecoration(
                    color: const Color(0xFFFFD143),
                    borderRadius: BorderRadius.circular(24),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.orange.withOpacity(0.2),
                        blurRadius: 20,
                        offset: const Offset(0, 10),
                      ),
                    ],
                    image: const DecorationImage(
                      image: AssetImage('assets/SVG/backz.png'),
                      fit: BoxFit.cover,
                      alignment: Alignment.center,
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
                            fontFamily: 'Nunito',
                            fontSize: 18,
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF333333),
                          ),
                        ),
                        SizedBox(height: 8),
                        Text(
                          "This is a title",
                          style: TextStyle(
                            fontFamily: 'Nunito',
                            fontSize: 25,
                            fontWeight: FontWeight.w800,
                            color: Color(0xFF1D1D1D),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 10),

              // -------------------------
              // 2. Profile Section (Green)
              // -------------------------
              _buildAnimatedItem(
                index: 1,
                child: Container(
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: const Color(0xFF22A45D),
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
                      // آواتار
                      Container(
                        width: 70,
                        height: 70,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          border: Border.all(color: Colors.white, width: 2),
                          image: const DecorationImage(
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
                              userName,
                              style: const TextStyle(
                                fontFamily: 'Nunito',
                                color: Colors.white,
                                fontSize: 25,
                                fontWeight: FontWeight.w900,
                              ),
                            ),
                            const SizedBox(height: 4),
                            const Text(
                              "Joined Oct 2017",
                              style: TextStyle(
                                fontFamily: 'Nunito',
                                fontWeight: FontWeight.w400,
                                color: Colors.white70,
                                fontSize: 15,
                              ),
                            ),
                          ],
                        ),
                      ),
                      // دکمه ویرایش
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
                            color: Colors.white,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 30),

              // -------------------------
              // 3. List Items
              // -------------------------
              // آیتم اول: Subscription
              _buildAnimatedItem(
                index: 2,
                child: SettingItem(
                  title: "Subscription",
                  subtitle: "(12 Days)",
                  subtitleColor: Colors.orange,
                  iconWidget: const Icon(
                    Icons.star_rounded,
                    color: Color(0xFF22A45D),
                    size: 32,
                  ),
                  onTap: () {},
                ),
              ),

              // آیتم دوم: Theme
              _buildAnimatedItem(
                index: 3,
                child: SettingItem(
                  title: "Theme - Light",
                  iconWidget: const Icon(
                    Icons.nightlight,
                    color: Color(0xFF22A45D),
                    size: 32,
                  ),
                  onTap: () {},
                ),
              ),

              // آیتم سوم: Support
              _buildAnimatedItem(
                index: 4,
                child: SettingItem(
                  title: "Support",
                  iconWidget: const Icon(
                    Icons.headset,
                    color: Color(0xFF22A45D),
                    size: 32,
                  ),
                  onTap: () {},
                ),
              ),

              // آیتم چهارم: Hotline
              _buildAnimatedItem(
                index: 5,
                child: SettingItem(
                  title: "Hotline",
                  iconWidget: const Icon(
                    Icons.phone_in_talk,
                    color: Color(0xFF22A45D),
                    size: 32,
                  ),
                  onTap: () {},
                ),
              ),

              // آیتم پنجم: Terms
              _buildAnimatedItem(
                index: 6,
                child: SettingItem(
                  title: "Terms and Conditions",
                  iconWidget: const Icon(
                    Icons.error,
                    color: Color(0xFF22A45D),
                    size: 32,
                  ),
                  onTap: () {},
                ),
              ),

              const SizedBox(height: 20),

              // آیتم آخر: Logout
              _buildAnimatedItem(
                index: 7,
                child: SettingItem(
                  title: "Logout",
                  isLogout: true,
                  iconWidget: Image.asset(
                    'assets/SVG/logout.png',
                    width: 25,
                    color: Colors.redAccent,
                  ),
                  onTap: () {},
                ),
              ),

              const SizedBox(height: 40),
            ],
          ),
        ),
      ),
    );
  }

  // متد کمکی برای ساخت آیتم‌های انیمیشنی
  Widget _buildAnimatedItem({required int index, required Widget child}) {
    return AnimatedOpacity(
      duration: Duration(milliseconds: 400 + (index * 50)),
      curve: Curves.easeOut,
      opacity: _itemVisible[index] ? 1.0 : 0.0,
      child: Transform.translate(
        offset: Offset(_itemVisible[index] ? 0 : 50, 0),
        child: AnimatedContainer(
          duration: Duration(milliseconds: 500 + (index * 50)),
          curve: Curves.easeOutBack,
          transform: Matrix4.translationValues(
            _itemVisible[index] ? 0 : -50,
            0,
            0,
          ),
          child: child,
        ),
      ),
    );
  }
}

// ویجت سفارشی برای هر سطر تنظیمات
class SettingItem extends StatelessWidget {
  final String title;
  final String? subtitle;
  final Color? subtitleColor;
  final Widget iconWidget;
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
                // آیکون سمت چپ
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
                            ? Colors.redAccent
                            : const Color(0xFF333333),
                        fontFamily: 'Nunito',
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
                  color: isLogout ? Colors.redAccent : const Color(0xFF333333),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
