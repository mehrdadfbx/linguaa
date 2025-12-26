import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Widget/RoadPainter.dart';
import 'dart:math';
import 'package:lingua/constants/app_colors.dart';

class LevelMapScreen extends StatefulWidget {
  const LevelMapScreen({super.key});

  @override
  State<LevelMapScreen> createState() => _LevelMapScreenState();
}

class _LevelMapScreenState extends State<LevelMapScreen> {
  final int totalLevels = 15;
  final int levelsPerImage = 5;
  final double imageHeight = 600.0;
  final int repetitions = 5;
  final double headerHeight = 230.0; // ارتفاع زیاد برای هدر
  final double topPadding =
      250.0; // تنظیم پدینگ بر اساس ارتفاع هدر (می‌توانید تنظیم کنید)

  @override
  Widget build(BuildContext context) {
    final double fullHeight = imageHeight * repetitions;
    return Scaffold(
      body: Stack(
        children: [
          // کل محتوا (بک‌گراند + جاده + مراحل) داخل یک اسکرول قرار می‌گیرند
          SingleChildScrollView(
            child: Stack(
              children: [
                // ۱. لایه پس‌زمینه (MapTopic) - با پدینگ از بالا
                Padding(
                  padding: EdgeInsets.only(top: topPadding),
                  child: Column(
                    children: List.generate(
                      repetitions,
                      (index) => Image.asset(
                        'assets/SVG/MapTopic.png',
                        fit: BoxFit.cover,
                      ),
                    ),
                  ),
                ),
                // ۲. لایه جاده (Vector) - با پدینگ از بالا
                Padding(
                  padding: EdgeInsets.only(top: topPadding),
                  child: Center(
                    child: CustomPaint(
                      painter: WavyRoadPainter(
                        waveCount:
                            30, // 🔥 تعداد پیچ‌ها (هرچی بیشتر → مسیر بلندتر)
                      ),
                      size: const Size(
                        90,
                        4000, // 🔥 ارتفاع زیاد = اسکرول واقعی
                      ),
                    ),
                  ),
                ),
                // ۳. لایه دکمه‌های مراحل - با پدینگ از بالا
                Padding(
                  padding: EdgeInsets.only(top: topPadding),
                  child: _buildLevelButtons(fullHeight),
                ),
              ],
            ),
          ),
          // ۴. لایه رابط کاربری ثابت (هدر + بج‌ها)
          _buildHeader(),
        ],
      ),
    );
  }

  Widget _buildLevelButtons(double fullHeight) {
    final double screenWidth = MediaQuery.of(context).size.width;
    return SizedBox(
      width: screenWidth,
      height: fullHeight,
      child: Stack(
        children: List.generate(totalLevels, (index) {
          double progressInImage = (index % levelsPerImage) / levelsPerImage;
          double yOffset = (index ~/ levelsPerImage) * imageHeight;
          // معکوس کردن سینوس با استفاده از منفی
          double xPos =
              screenWidth / 2 +
              -sin(progressInImage * 2 * pi) * (screenWidth * 0.25);
          double yPos = yOffset + (progressInImage * imageHeight) + 50;
          return Positioned(
            left: xPos - 27.5,
            top: yPos,
            child: _buildLevelCircle(index + 1),
          );
        }),
      ),
    );
  }

  Widget _buildLevelCircle(int level) {
    bool isLocked = level > 3;
    return Container(
      width: 55,
      height: 55,
      decoration: BoxDecoration(
        color: isLocked ? Colors.grey[400] : Colors.orange,
        shape: BoxShape.circle,
        border: Border.all(color: Colors.white, width: 4),
        boxShadow: [BoxShadow(color: Colors.black26, blurRadius: 8)],
      ),
      child: Center(
        child: isLocked
            ? const Icon(Icons.lock, color: Colors.white, size: 20)
            : Text(
                '$level',
                style: const TextStyle(
                  color: Colors.white,
                  fontWeight: FontWeight.bold,
                ),
              ),
      ),
    );
  }

  Widget _buildHeader() {
    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: Container(
        height: headerHeight,
        decoration: const BoxDecoration(
          image: DecorationImage(
            image: AssetImage(
              'assets/SVG/TopicPage.png',
            ), // مسیر تصویر PNG برای بک‌گراند هدر
            fit: BoxFit.cover,
            alignment:
                Alignment.topCenter, // فقط قسمت بالای تصویر نمایش داده شود
          ),
        ),
        padding: EdgeInsets.only(
          top: MediaQuery.of(context).padding.top + 45,
          left: 20,
          right: 20,
        ),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // آیکون پروفایل در سمت چپ و وسط ارتفاع
            Image.asset(
              'assets/SVG/Profile.png', // مسیر آیکون پروفایل PNG (این را با مسیر واقعی جایگزین کنید)
              width: 50,
              height: 50,
              fit: BoxFit.cover,
            ),
            const SizedBox(width: 16),
            // بخش‌های کنار پروفایل: Part1: Ask Question? و section1, part3
            // این بخش را بر اساس تفسیر شما پیاده‌سازی کردم؛ می‌توانید سفارشی کنید
            const Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Nature',
                    style: TextStyle(color: Colors.black, fontSize: 16),
                  ),
                  SizedBox(height: 4),
                  Text(
                    'Walking in the Jungle',
                    style: TextStyle(
                      color: Colors.black,
                      fontSize: 20,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
            // سمت راست: بج‌های الماس و آتش (دو تابع جدا)
            Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                _diamondBadge("4/5"), // بج الماس
                const SizedBox(height: 10),
                _fireBadge("36"), // بج آتش (streak)
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _diamondBadge(String count) {
    // تابع جدا برای بج الماس
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.warning100,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.warning500, width: 1),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/SVG/GemIcon.svg',
            width: 13,
            height: 13,
            cacheColorFilter: true,
          ),
          const SizedBox(width: 6),
          Text(
            count,
            style: const TextStyle(
              fontFamily: 'Nunito',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.overlay,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.all(1),
            decoration: const BoxDecoration(
              color: AppColors.warning500,
              shape: BoxShape.circle,
            ),
            child: Image.asset('assets/SVG/plus.png', width: 13, height: 13),
          ),
        ],
      ),
    );
  }

  Widget _fireBadge(String count) {
    // تابع جدا برای بج آتش (streak)
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: AppColors.warning100,
        borderRadius: BorderRadius.circular(28),
        border: Border.all(color: AppColors.warning500, width: 1),
      ),
      child: Row(
        children: [
          SvgPicture.asset(
            'assets/SVG/Streak.svg',
            width: 13,
            height: 13,
            cacheColorFilter: true,
          ),
          const SizedBox(width: 6),
          Text(
            count,
            style: const TextStyle(
              fontFamily: 'Nunito',
              fontSize: 10,
              fontWeight: FontWeight.w600,
              color: AppColors.overlay,
            ),
          ),
          const SizedBox(width: 6),
          Container(
            padding: const EdgeInsets.all(1),
            decoration: const BoxDecoration(
              color: AppColors.warning500,
              shape: BoxShape.circle,
            ),
            child: Image.asset('assets/SVG/plus.png', width: 13, height: 13),
          ),
        ],
      ),
    );
  }
}
