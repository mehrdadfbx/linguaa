// Courses_screen/LevelSelectionBottomSheet.dart
import 'package:flutter/material.dart';
import 'package:lingua/Courses_screen/ElementaryA2.dart';
import 'package:lingua/Courses_screen/IntermediateB1.dart';
import 'package:lingua/Courses_screen/Upper%20Intermediate%20B2.dart';
import 'package:lingua/Courses_screen/courses_screen.dart';
import 'package:lingua/Courses_screen/languageLevels.dart';

class LevelSelectionBottomSheet extends StatefulWidget {
  final String currentLevel;
  final String currentIcon;
  final double screenWidth;
  final double screenHeight;

  const LevelSelectionBottomSheet({
    super.key,
    required this.currentLevel,
    required this.currentIcon,
    required this.screenWidth,
    required this.screenHeight,
    required List<Map<String, dynamic>> languageLevels,
  });

  @override
  State<LevelSelectionBottomSheet> createState() =>
      _LevelSelectionBottomSheetState();
}

class _LevelSelectionBottomSheetState extends State<LevelSelectionBottomSheet> {
  @override
  Widget build(BuildContext context) {
    return Container(
      height: widget.screenHeight * 0.6,
      decoration: BoxDecoration(
        color: const Color(0xFFF6F7F9),
        borderRadius: const BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.2),
            blurRadius: 20,
            spreadRadius: 5,
          ),
        ],
      ),
      child: Padding(
        padding: const EdgeInsets.all(6.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.fromLTRB(20, 10, 16, 5),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    "Select Your Level",
                    style: TextStyle(
                      fontSize: widget.screenWidth * 0.043,
                      fontWeight: FontWeight.bold,
                      color: const Color(0xFF454545),
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView.builder(
                padding: const EdgeInsets.all(16),
                itemCount: languageLevels.length,
                itemBuilder: (context, index) {
                  final level = languageLevels[index];
                  final isSelected = widget.currentLevel == level['title'];

                  return GestureDetector(
                    onTap: () {
                      // بستن BottomSheet
                      Navigator.pop(context);

                      // رفتن به صفحه مربوط به سطح انتخاب شده
                      _navigateToLevelPage(context, level['title'] as String);
                    },
                    child: Container(
                      margin: const EdgeInsets.only(bottom: 12),
                      padding: EdgeInsets.all(widget.screenWidth * 0.025),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: isSelected
                                ? (level['shadowColor'] as Color).withOpacity(
                                    0.9,
                                  )
                                : Colors.black.withOpacity(0.1),
                            blurRadius: isSelected ? 0 : 0,
                            offset: const Offset(0, 3),
                          ),
                        ],
                      ),
                      child: Row(
                        children: [
                          Container(
                            width: 40,
                            height: 40,
                            margin: EdgeInsets.only(
                              right: widget.screenWidth * 0.04,
                            ),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(10),
                            ),
                            child: ClipRRect(
                              borderRadius: BorderRadius.circular(9),
                              child: Image.asset(
                                level['icon'] as String,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) {
                                  return Container(
                                    color: (level['shadowColor'] as Color)
                                        .withOpacity(0.2),
                                  );
                                },
                              ),
                            ),
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  level['title'] as String,
                                  style: TextStyle(
                                    fontSize: widget.screenWidth * 0.033,
                                    fontWeight: FontWeight.w600,
                                    color: const Color(0xFF454545),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          Container(
                            width: 28,
                            height: 28,
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: Colors.transparent,
                            ),
                            child: Center(
                              child: isSelected
                                  ? const Icon(
                                      Icons.check,
                                      size: 24,
                                      color: Colors.green,
                                    )
                                  : Icon(
                                      Icons.arrow_forward_ios,
                                      size: 20,
                                      color: Colors.grey.shade600,
                                    ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  void _navigateToLevelPage(BuildContext context, String levelTitle) {
    switch (levelTitle) {
      case 'Beginner A1':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const CourseScreen()),
        );
        break;
      case 'Elementary A2':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ElementaryA2()),
        );
        break;
      case 'Intermediate B1':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const IntermediateB1()),
        );
        break;
      case 'Upper Intermediate B2':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const UpperIntermediateB2()),
        );
        break;
      case 'Advanced C1':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ElementaryA2()),
        );
        break;
      case 'Proficiency C2':
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ElementaryA2()),
        );
        break;
      default:
        Navigator.push(
          context,
          MaterialPageRoute(builder: (context) => const ElementaryA2()),
        );
    }
  }
}
