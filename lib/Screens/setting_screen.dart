import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool isDark = false;
  bool soundOn = true;
  double textScale = 1.0;

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    final bool isTablet = screenWidth > 600;

    // محاسبه ابعاد بر اساس نوع دستگاه
    final double tileHeight = isTablet
        ? screenHeight * 0.09
        : screenHeight * 0.075;
    final double tilePaddingHorizontal = isTablet
        ? screenWidth * 0.04
        : screenWidth * 0.05;
    final double tilePaddingVertical = isTablet
        ? screenHeight * 0.025
        : screenHeight * 0.02;
    final double iconSize = isTablet ? 28.0 : 22.0;
    final double fontSize = isTablet ? 18.0 : 16.0;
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
            fontWeight: FontWeight.w600,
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
                trailing: Switch(
                  value: isDark,
                  activeColor: Colors.orange,
                  onChanged: (v) => setState(() => isDark = v),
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
                trailing: Switch(
                  value: soundOn,
                  activeColor: Colors.orange,
                  onChanged: (v) => setState(() => soundOn = v),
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
                        color: Colors.grey,
                        fontSize: isTablet ? 16.0 : 14.0,
                      ),
                    ),
                    SizedBox(width: isTablet ? 8.0 : 6.0),
                    Icon(
                      Icons.chevron_right,
                      color: Colors.grey,
                      size: isTablet ? 24.0 : 20.0,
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
                  size: isTablet ? 24.0 : 20.0,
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
    required String imagePath, // تغییر از IconData به String
    required double iconSize,
    required String title,
    required double fontSize,
    required Widget trailing,
  }) {
    return Container(
      height: tileHeight,
      padding: EdgeInsets.symmetric(
        horizontal: tilePaddingHorizontal,
        vertical: tilePaddingVertical,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: avatarRadius * 2,
            height: avatarRadius * 2,

            child: Center(
              child: Image.asset(
                imagePath,
                width: iconSize * 1.4,
                height: iconSize * 1.4,
                fit: BoxFit.contain,
                errorBuilder: (context, error, stackTrace) {
                  // اگر تصویر پیدا نشد، آیکون پیش‌فرض نشان داده شود
                  return Icon(Icons.image_not_supported, size: iconSize);
                },
              ),
            ),
          ),
          SizedBox(width: screenWidth * 0.04),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF333333),
              ),
            ),
          ),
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
    required String imagePath, // اضافه کردن پارامتر تصویر
    required double iconSize,
    required double fontSize,
  }) {
    final List<double> sizes = [0.85, 0.95, 1.05, 1.15];
    final List<double> textSizes = isTablet
        ? [14.0, 16.0, 18.0, 20.0]
        : [12.0, 14.0, 16.0, 18.0];

    return Container(
      height: tileHeight + screenHeight * 0.04,
      padding: EdgeInsets.symmetric(
        horizontal: tilePaddingHorizontal,
        vertical: tilePaddingVertical,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(screenWidth * 0.04),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.08),
            spreadRadius: 0,
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Row(
        children: [
          SizedBox(
            width: avatarRadius * 2,
            height: avatarRadius * 2,

            child: Center(
              child: Image.asset(
                imagePath,
                width: iconSize * 1.4,
                height: iconSize * 1.4,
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
          Expanded(
            child: Text(
              'Text Size',
              style: TextStyle(
                fontSize: fontSize,
                fontWeight: FontWeight.w700,
                color: const Color(0xFF333333),
              ),
            ),
          ),
          Transform.translate(
            offset: const Offset(0, 12), // عدد رو می‌تونی 3 تا 6 تست کنی
            child: _textSizeSelector(
              screenWidth: screenWidth,
              sizes: sizes,
              textSizes: textSizes,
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
    return SizedBox(
      width: screenWidth * 0.35,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          // خط + دایره‌ها
          SizedBox(
            height: 36,
            child: Stack(
              alignment: Alignment.center,
              children: [
                // خط پشت دایره‌ها
                Positioned(
                  left: 10,
                  right: 10,
                  child: Container(height: 1.5, color: Colors.grey.shade300),
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: List.generate(sizes.length, (index) {
                    final bool selected = textScale == sizes[index];

                    return GestureDetector(
                      onTap: () => setState(() => textScale = sizes[index]),
                      child: Stack(
                        alignment: Alignment.center,
                        children: [
                          AnimatedContainer(
                            duration: const Duration(milliseconds: 200),
                            width: selected ? 22 : 18,
                            height: selected ? 22 : 18,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: selected
                                  ? Colors.orange
                                  : Colors.grey.shade400,
                              boxShadow: selected
                                  ? [
                                      BoxShadow(
                                        color: Colors.orange.withOpacity(0.3),
                                        blurRadius: 4,
                                        spreadRadius: 1,
                                      ),
                                    ]
                                  : null,
                            ),
                          ),
                          // تیک سفید داخل دایره انتخاب شده
                          if (selected)
                            const Icon(
                              Icons.check,
                              color: Colors.white,
                              size: 12,
                            ),
                        ],
                      ),
                    );
                  }),
                ),
              ],
            ),
          ),

          // متن‌های زیر دایره‌ها
          SizedBox(height: 4),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              textSizes.length,
              (index) => Text(
                'A',
                style: TextStyle(
                  fontSize: textSizes[index],
                  fontWeight: FontWeight.bold,
                  color: textScale == sizes[index]
                      ? Colors.orange
                      : Colors.grey.shade600,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
