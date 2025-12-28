import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';
import 'package:lingua/Widget/RoadPainter.dart';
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
  final double headerHeight = 280.0;
  final double topPadding = 8.0;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        clipBehavior: Clip.none,

        children: [
          SingleChildScrollView(
            clipBehavior: Clip.none,
            child: Stack(
              children: [
                Padding(
                  padding: EdgeInsets.only(top: topPadding),
                  child: Column(
                    children: List.generate(
                      repetitions,
                      (index) => Image.asset(
                        'assets/SVG/MapTopic.png',
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.only(top: 350),
                  child: Center(
                    child: CustomPaint(
                      painter: WavyRoadPainter(waveCount: 25),
                      size: const Size(90, 4000),
                    ),
                  ),
                ),
                // لایه دکمه‌های مراحل با SVG
                Padding(
                  padding: EdgeInsets.only(top: 350),
                  child: _buildLevelButtons(4000),
                ),
              ],
            ),
          ),
          _buildHeader(),
          Positioned(
            top: 0,
            left: 0,
            right: 0,
            child: IgnorePointer(
              child: CustomPaint(
                painter: HeaderCurveBorderPainter(),
                size: Size(MediaQuery.of(context).size.width, headerHeight),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLevelButtons(double fullHeight) {
    final double screenWidth = MediaQuery.of(context).size.width;
    final double roadWidth = 90;
    final double roadHeight = 4000;

    final painter = WavyRoadPainter(waveCount: 25);
    final Size roadSize = Size(roadWidth, roadHeight);

    final tangents = painter.calculateTangentsBySpacingGlobal(
      roadSize,
      spacing: 150, // فاصله بین مرحله‌ها — کم یا زیاد کن تا تعداد تغییر کنه
    );

    return SizedBox(
      width: screenWidth,
      height: fullHeight,
      child: Stack(
        clipBehavior: Clip.none,
        children: List.generate(tangents.length, (i) {
          final t = tangents[i];
          final pos = t.position;

          final double screenX = (screenWidth / 2) - (roadWidth / 2) + pos.dx;
          final double screenY = pos.dy;

          final bool isStart = i == 0;
          final bool isLocked = !isStart && i > 2;

          final double iconWidth = isStart ? 120.0 : 70.0;
          final double iconHeight = isStart ? 120.0 : 70.0;
          final double offsetX = iconWidth / 2;
          final double offsetY = iconHeight / 2;

          return Positioned(
            left: screenX - offsetX,
            top: screenY - offsetY,
            child: GestureDetector(
              onTap: () {
                if (!isLocked) {
                  debugPrint('Level $i tapped');
                }
              },
              child: isStart
                  ? Image.asset(
                      'assets/SVG/StartIcon.png',
                      width: iconWidth,
                      height: iconHeight,
                      fit: BoxFit
                          .contain, // اضافه کردن این خط  fit: BoxFit.contain,
                    )
                  : Image.asset(
                      isLocked ? 'assets/SVG/Lock.png' : 'assets/SVG/BtnN.png',
                      width: iconWidth,
                      height: iconHeight,
                      fit: BoxFit.contain, // اضافه کردن این خط
                    ),
            ),
          );
        }),
      ),
    );
  }

  Widget _buildHeader() {
    final screenWidth = MediaQuery.of(context).size.width;

    return Positioned(
      top: 0,
      left: 0,
      right: 0,
      child: ClipPath(
        clipper: HeaderCurveClipper(),
        child: Container(
          height: headerHeight,
          decoration: const BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/SVG/TopicPage.png'),
              fit: BoxFit.cover,
              alignment: Alignment.topCenter,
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
              Image.asset(
                'assets/SVG/Profile.png',
                width: 50,
                height: 50,
                fit: BoxFit.cover,
              ),
              const SizedBox(width: 16),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text(
                      'Nature',
                      style: TextStyle(color: Colors.black, fontSize: 16),
                    ),
                    const SizedBox(height: 4),
                    Text(
                      'Walking in the Jungle',
                      style: TextStyle(
                        color: Colors.black,
                        fontSize: screenWidth * 0.048,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              Column(
                children: [
                  _diamondBadge("4/5"),
                  const SizedBox(height: 10),
                  _fireBadge("36"),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _diamondBadge(String count) {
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

class HeaderCurveClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    final path = Path();

    path.lineTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width / 2,
      size.height - 85, // هرچی عدد منفی‌تر → قوس بیشتر
      size.width,
      size.height - 45,
    );

    path.lineTo(size.width, 0);
    path.close();

    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}

class HeaderCurveBorderPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..color = Colors.grey.shade200
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.5
      ..isAntiAlias = true;

    final path = Path();

    path.moveTo(0, size.height - 40);

    path.quadraticBezierTo(
      size.width / 2,
      size.height - 85,
      size.width,
      size.height - 45,
    );

    canvas.drawPath(path, paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
