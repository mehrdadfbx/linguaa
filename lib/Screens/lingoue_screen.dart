import 'package:flutter/material.dart';

class SettingsBottomSheet extends StatefulWidget {
  const SettingsBottomSheet({super.key});

  @override
  State<SettingsBottomSheet> createState() => _SettingsBottomSheetState();
}

class _SettingsBottomSheetState extends State<SettingsBottomSheet> {
  String selectedLevel = "Intermediate";

  final List<Map<String, dynamic>> languageLevels = [
    {
      'title': 'AI Grammar Assistant',
      'icon': 'assets/SVG/photo_2025-10-25_13-04-10 1.png',
      'color': Colors.blue,
    },
    {
      'title': 'Dictionary',
      'subtitle': 'Can hold basic conversations',
      'icon': 'assets/SVG/Guess the Word.png',
      'color': Colors.green,
    },
    {
      'title': 'Leitner Box',
      'icon': 'assets/SVG/Connecting Word.png',
      'color': Colors.orange,
    },
    {
      'title': 'Planner', 'icon': 'assets/SVG/Lesson.png', // اصلاح شده
      'color': Colors.purple,
    },
    {
      'title': 'Level test',
      'icon': 'assets/SVG/Lesson2.png', // اصلاح شده
      'color': Colors.blueAccent,
    },
  ];

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;

    return Container(
      height: screenHeight * 0.6,
      decoration: const BoxDecoration(
        color: Color(0xFFF6F7F9),
        borderRadius: BorderRadius.only(
          topLeft: Radius.circular(25),
          topRight: Radius.circular(25),
        ),
      ),
      child: Column(
        children: [
          // هدر پروفایل
          Container(
            padding: const EdgeInsets.fromLTRB(25, 25, 25, 20),
            child: Row(
              children: [
                Container(
                  width: 60,
                  height: 60,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(15),
                    border: Border.all(color: Colors.grey.shade300, width: 1.5),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(14),
                    child: Image.asset(
                      'assets/SVG/AvaUser.png',
                      fit: BoxFit.cover,
                      errorBuilder: (context, error, stackTrace) {
                        print('Error loading AvaUser.png: $error');
                        return Container(
                          color: Colors.blue.withOpacity(0.1),
                          child: Icon(
                            Icons.person,
                            size: 30,
                            color: Colors.blue,
                          ),
                        );
                      },
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Lingua',
                        style: TextStyle(
                          fontSize: screenWidth * 0.06,
                          fontWeight: FontWeight.bold,
                          color: const Color(0xFF454545),
                        ),
                      ),
                      const SizedBox(height: 4),
                      Text(
                        'Make language learning feel like a game!',
                        style: TextStyle(
                          fontSize: screenWidth * 0.036,
                          color: Colors.grey.shade600,
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),

          // خط جداکننده
          Container(
            height: 1,
            margin: const EdgeInsets.fromLTRB(25, 0, 25, 15),
            color: Colors.grey.shade300,
          ),

          // لیست سطوح زبان
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: languageLevels.length,
              itemBuilder: (context, index) {
                final level = languageLevels[index];

                return Container(
                  margin: const EdgeInsets.only(bottom: 20),
                  padding: EdgeInsets.all(screenWidth * 0.025),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(22),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.08),
                        blurRadius: 12,
                        spreadRadius: 1,
                        offset: const Offset(0, 5),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      // کانتینر عکس با پس‌زمینه سفید
                      Container(
                        width: 50,
                        height: 50,
                        margin: EdgeInsets.only(right: screenWidth * 0.04),
                        decoration: BoxDecoration(
                          color: Colors.white, // پس‌زمینه سفید
                          borderRadius: BorderRadius.circular(10),
                          border: Border.all(
                            color: Colors.grey.shade200,
                            width: 1,
                          ),
                        ),
                        child: ClipRRect(
                          borderRadius: BorderRadius.circular(9),
                          child: _buildLevelIcon(level),
                        ),
                      ),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              level['title'] as String,
                              style: TextStyle(
                                fontSize: screenWidth * 0.04,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF454545),
                              ),
                            ),
                          ],
                        ),
                      ),
                      // آیکون فلش
                      Icon(
                        Icons.arrow_forward_ios,
                        size: 20,
                        color: const Color.fromARGB(255, 46, 46, 46),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  // تابع جداگانه برای ساخت آیکون سطح
  Widget _buildLevelIcon(Map<String, dynamic> level) {
    return Image.asset(
      level['icon'] as String,
      fit: BoxFit.contain, // تغییر از cover به contain
      errorBuilder: (context, error, stackTrace) {
        print('Error loading image ${level['icon']}: $error');
        return Container(
          color: (level['color'] as Color).withOpacity(0.1),
          child: Center(
            child: Icon(
              _getIconForLevel(level['title'] as String),
              color: level['color'] as Color,
              size: 30,
            ),
          ),
        );
      },
    );
  }

  // تابع کمکی برای آیکون‌های جایگزین
  IconData _getIconForLevel(String level) {
    switch (level) {
      case 'Beginner':
        return Icons.school;
      case 'Intermediate':
        return Icons.chat_bubble_outline;
      case 'Advanced':
        return Icons.auto_awesome;
      case 'Native':
        return Icons.flag;
      default:
        return Icons.language;
    }
  }
}
