import 'package:flutter/material.dart';
import 'package:lingua/Profile_screen/TextScale_Provider.dart';
import 'package:provider/provider.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDark = false;
  bool soundOn = true;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final bool isTablet = screenWidth > 600;

    // محاسبه ابعاد بر اساس نوع دستگاه - افزایش ارتفاع
    final double tileHeight = isTablet
        ? screenHeight *
              0.11 // ✅ افزایش از 0.09 به 0.11
        : screenHeight * 0.09; // ✅ افزایش از 0.075 به 0.09

    final double tilePaddingHorizontal = isTablet
        ? screenWidth * 0.04
        : screenWidth * 0.05;

    final double tilePaddingVertical = isTablet
        ? screenHeight *
              0.035 // ✅ افزایش از 0.025 به 0.035
        : screenHeight * 0.03; // ✅ افزایش از 0.02 به 0.03

    final double iconSize = isTablet ? 28.0 : 22.0;
    final double fontSize = isTablet ? 16.0 : 14.0;
    final double avatarRadius = isTablet ? 22.0 : 18.0;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        elevation: 0,
        backgroundColor: Colors.transparent,
        foregroundColor: Colors.black,
        centerTitle: true,
        title: Text(
          'Settings',
          style: TextStyle(
            fontWeight: FontWeight.w700,
            fontSize: isTablet ? 24.0 : 20.0,
          ),
        ),
      ),
      body: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: isTablet ? screenWidth * 0.1 : 16.0,
          vertical: screenHeight * 0.02,
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              _tile(
                screenWidth: screenWidth,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/moon.png', // اضافه کردن مسیر تصویر
                iconSize: iconSize,
                title: 'Theme',
                fontSize: fontSize,
                trailing: Transform.scale(
                  scale: 0.85, // مقدار را بین 0.5 تا 1 تنظیم کنید
                  child: Switch(
                    value: isDark,
                    onChanged: (v) => setState(() => isDark = v),
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: const Color.fromARGB(
                      255,
                      231,
                      231,
                      231,
                    ),
                    activeColor: Colors.white,
                    activeTrackColor: Colors.orangeAccent,
                    trackOutlineColor: MaterialStateProperty.all(
                      Colors.transparent,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              _tile(
                screenWidth: screenWidth,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/VolumeUp.png',
                iconSize: iconSize,
                title: 'Sounds effect',
                fontSize: fontSize,
                trailing: Transform.scale(
                  scale: 0.85, // مقدار را بین 0.5 تا 1 تنظیم کنید
                  child: Switch(
                    value: soundOn,
                    onChanged: (v) => setState(() => soundOn = v),
                    inactiveThumbColor: Colors.white,
                    inactiveTrackColor: const Color.fromARGB(
                      255,
                      231,
                      231,
                      231,
                    ),
                    activeColor: Colors.white,
                    activeTrackColor: Colors.orangeAccent,
                    trackOutlineColor: MaterialStateProperty.all(
                      Colors.transparent,
                    ),
                  ),
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              _tile(
                screenWidth: screenWidth,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/translate.png',
                iconSize: iconSize,
                title: 'Language',
                fontSize: fontSize,
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      'English',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 118, 118, 118),
                        fontSize: isTablet ? 16.0 : 14.0,
                      ),
                    ),
                    SizedBox(width: isTablet ? 8.0 : 6.0),
                    Icon(
                      Icons.chevron_right,
                      color: const Color.fromARGB(255, 106, 106, 106),
                      size: isTablet ? 30.0 : 28.0,
                    ),
                  ],
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              _textSizeTile(
                screenWidth: screenWidth,
                screenHeight: screenHeight,
                isTablet: isTablet,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/smallcaps.png', // اضافه کردن مسیر تصویر
                iconSize: iconSize,
                fontSize: fontSize,
              ),
              SizedBox(height: screenHeight * 0.015),
              _tile(
                screenWidth: screenWidth,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/security-safe.png',
                iconSize: iconSize,
                title: 'Privacy & Policy',
                fontSize: fontSize,
                trailing: Icon(
                  Icons.chevron_right,
                  color: Colors.grey,
                  size: isTablet ? 24.0 : 20.0,
                ),
              ),
              SizedBox(height: screenHeight * 0.015),
              _tile(
                screenWidth: screenWidth,
                tileHeight: tileHeight,
                tilePaddingHorizontal: tilePaddingHorizontal,
                tilePaddingVertical: tilePaddingVertical,
                avatarRadius: avatarRadius,
                imagePath: 'assets/SVG/message-question.png',
                iconSize: iconSize,
                title: 'Terms and Conditions',
                fontSize: fontSize,
                trailing: Icon(
                  Icons.chevron_right,
                  color: Colors.grey,
                  size: isTablet ? 30.0 : 24.0,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _tile({
    required double screenWidth,
    required double tileHeight,
    required double tilePaddingHorizontal,
    required double tilePaddingVertical,
    required double avatarRadius,
    required String imagePath,
    required double iconSize,
    required String title,
    required double fontSize,
    required Widget trailing,
  }) {
    // برای اینکه آیکون‌ها واقعاً بزرگ به نظر برسند، ضریب را اینجا تنظیم کنید
    // مثلاً 2.5 برابر سایز استاندارد
    final double adjustedIconSize = iconSize * 1.5;

    return Container(
      height: tileHeight * 0.91,
      margin: const EdgeInsets.only(bottom: 4), // کمی فاصله برای سایه زیرین
      padding: EdgeInsets.symmetric(
        horizontal: tilePaddingHorizontal,
        // پدینگ عمودی را کم می‌کنیم تا آیکون فضای رشد داشته باشد
        vertical: tilePaddingVertical * 0.2,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            offset: const Offset(0, 4),
            blurRadius: 8,
          ),
        ],
      ),
      child: Row(
        children: [
          // بخش آیکون
          SizedBox(
            // عرض را کمی بیشتر از سایز آیکون می‌گیریم تا فضای تنفس داشته باشد
            width: adjustedIconSize * 1,
            height: double.infinity, // از تمام ارتفاع تایل استفاده کند
            child: Center(
              child: Image.asset(
                imagePath,
                width: adjustedIconSize,
                height: adjustedIconSize,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(Icons.image_not_supported, size: iconSize);
                },
              ),
            ),
          ),

          SizedBox(width: screenWidth * 0.03), // فاصله بین آیکون و متن
          // بخش متن
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w500,
                color: const Color(0xFF333333),
              ),
            ),
          ),

          // بخش انتهایی (سوئیچ یا فلش)
          trailing,
        ],
      ),
    );
  }

  Widget _textSizeTile({
    required double screenWidth,
    required double screenHeight,
    required bool isTablet,
    required double tileHeight,
    required double tilePaddingHorizontal,
    required double tilePaddingVertical,
    required double avatarRadius,
    required String imagePath,
    required double iconSize,
    required double fontSize,
  }) {
    final List<double> sizes = [0.85, 1.0, 1.15, 1.3];
    final List<double> textSizes = isTablet
        ? [14.0, 16.0, 18.0, 20.0]
        : [12.0, 14.0, 16.0, 18.0];
    final currentScale = context.watch<TextScaleProvider>().scale;

    return Container(
      height: tileHeight,
      padding: EdgeInsets.symmetric(
        horizontal: tilePaddingHorizontal,
        // پدینگ عمودی را کمی کمتر می‌کنیم تا فضای مفید بیشتر شود
        vertical: tilePaddingVertical * 0.5,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 0,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // --- آیکون سمت چپ ---
          SizedBox(
            width: avatarRadius * 2,
            height: avatarRadius * 2,
            child: Center(
              child: Image.asset(
                imagePath,
                width: iconSize * 1.6,
                height: iconSize * 1.6,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  return Icon(
                    Icons.text_fields,
                    size: iconSize,
                    color: Colors.green,
                  );
                },
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.04),

          // --- عنوان Text Size ---
          Text(
            'Text Size',
            style: TextStyle(
              fontSize: fontSize,
              fontWeight: FontWeight.w500,
              color: const Color(0xFF333333),
            ),
          ),

          const Spacer(),
          Padding(
            padding: EdgeInsets.only(top: isTablet ? 12.0 : 8.0),
            child: FittedBox(
              fit: BoxFit.scaleDown,
              alignment: Alignment.center,
              child: _textSizeSelector(
                screenWidth: screenWidth,
                sizes: sizes,
                textSizes: textSizes,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _textSizeSelector({
    required double screenWidth,
    required List<double> sizes,
    required List<double> textSizes,
  }) {
    // مقدار فعلی scale را از provider می‌خوانیم
    final currentScale = context.watch<TextScaleProvider>().scale;

    double containerWidth = screenWidth * 0.50;
    if (containerWidth < 140) {
      containerWidth = 140;
    }

    return SizedBox(
      width: containerWidth,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          SizedBox(
            height: 40,
            child: Stack(
              alignment: Alignment.center,
              children: [
                Positioned(
                  left: 10,
                  right: 10,
                  child: Container(
                    height: 2,
                    color: Colors.black.withOpacity(0.1),
                  ),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(sizes.length, (index) {
                    final selected = currentScale == sizes[index];
                    return GestureDetector(
                      onTap: () {
                        // به‌روزرسانی مقدار در provider
                        context.read<TextScaleProvider>().setScale(
                          sizes[index],
                        );
                      },
                      behavior: HitTestBehavior.translucent,
                      child: Container(
                        width: 30,
                        alignment: Alignment.center,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            AnimatedContainer(
                              duration: const Duration(milliseconds: 200),
                              width: selected ? 25 : 22,
                              height: selected ? 25 : 22,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: selected
                                    ? Colors.orange
                                    : Colors.grey[300],
                                boxShadow: selected
                                    ? [
                                        BoxShadow(
                                          color: Colors.orange.withOpacity(0.4),
                                          blurRadius: 6,
                                          spreadRadius: 1,
                                        ),
                                      ]
                                    : null,
                              ),
                            ),
                            if (selected)
                              const Icon(
                                Icons.check,
                                color: Colors.white,
                                size: 14,
                              ),
                          ],
                        ),
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),
          const SizedBox(height: 0),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              textSizes.length,
              (i) => SizedBox(
                width: 30,
                child: Text(
                  'A',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: textSizes[i] * 1,
                    fontWeight: FontWeight.w900,
                    color: currentScale == sizes[i]
                        ? const Color.fromARGB(255, 0, 0, 0)
                        : Colors.grey[400],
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
