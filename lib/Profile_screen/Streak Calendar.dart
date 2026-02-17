import 'package:flutter/material.dart';

class StreakCalendarPage extends StatefulWidget {
  const StreakCalendarPage({super.key});

  @override
  State<StreakCalendarPage> createState() => _StreakCalendarPageState();
}

class _StreakCalendarPageState extends State<StreakCalendarPage> {
  // Sample data for streaks - adjust as needed
  final int currentStreak = 122;
  final List<int> highlightedDays = [
    1,
    2,
    3,
    4,
    5,
    6,
    7,
    8,
    9,
    10,
    11,
    12,
    13,
    14,
    15,
    16,
    17,
    18,
    19,
    20,
    21,
  ]; // Days with streaks up to 21

  @override
  Widget build(BuildContext context) {
    // Get screen dimensions for responsiveness
    final double screenWidth = MediaQuery.of(context).size.width;
    final double screenHeight = MediaQuery.of(context).size.height;
    final double baseFontSize = screenWidth * 0.04; // Scale font based on width
    final double paddingScale = screenWidth * 0.05; // Responsive padding
    final double cardHeight = screenHeight * 0.25; // Responsive card height
    final double calendarCellSize = screenWidth / 8; // For 7 days + margin

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios, color: Colors.black),
          onPressed: () {}, // Add navigation logic if needed
        ),
        title: Text(
          'Streak Calendar',
          style: TextStyle(
            color: Colors.black,
            fontSize: baseFontSize * 1.2,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        child: Padding(
          padding: EdgeInsets.all(paddingScale),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // Streak Card
              Container(
                height: cardHeight,
                decoration: BoxDecoration(
                  color: Colors.yellow[300],
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Stack(
                  children: [
                    // Background rays or pattern - simulate with gradient or image if needed
                    Positioned.fill(
                      child: Container(
                        decoration: BoxDecoration(
                          gradient: RadialGradient(
                            colors: [Colors.yellow[200]!, Colors.yellow[400]!],
                            center: Alignment.center,
                          ),
                        ),
                      ),
                    ),
                    // Content
                    Padding(
                      padding: EdgeInsets.all(paddingScale * 0.5),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              Row(
                                children: [
                                  Icon(
                                    Icons.whatshot,
                                    color: Colors.red,
                                    size: baseFontSize * 1.5,
                                  ),
                                  SizedBox(width: paddingScale * 0.2),
                                  Text(
                                    'Streak',
                                    style: TextStyle(
                                      color: Colors.black,
                                      fontSize: baseFontSize * 1.5,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ],
                              ),
                              Text(
                                '$currentStreak Streak',
                                style: TextStyle(
                                  color: Colors.black,
                                  fontSize: baseFontSize * 2,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              Text(
                                'Streak Days',
                                style: TextStyle(
                                  color: Colors.black54,
                                  fontSize: baseFontSize,
                                ),
                              ),
                            ],
                          ),
                          // Purple monster image - replace with your asset
                          Image.network(
                            'https://via.placeholder.com/100x100/9932CC/FFFFFF?text=Monster', // Replace with actual asset or URL
                            width: screenWidth * 0.25,
                            height: screenWidth * 0.25,
                          ),
                        ],
                      ),
                    ),
                    // Watch button
                    Positioned(
                      bottom: paddingScale * 0.5,
                      left: paddingScale * 0.5,
                      child: ElevatedButton.icon(
                        onPressed: () {}, // Add video watch logic
                        icon: const Icon(Icons.play_arrow, color: Colors.white),
                        label: const Text(
                          'Watch',
                          style: TextStyle(color: Colors.white),
                        ),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.green,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(20),
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              SizedBox(height: paddingScale * 0.5),
              // Streak Freezes message
              Container(
                padding: EdgeInsets.symmetric(
                  horizontal: paddingScale * 0.5,
                  vertical: paddingScale * 0.3,
                ),
                decoration: BoxDecoration(
                  color: Colors.blue[50],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        Icon(
                          Icons.ac_unit,
                          color: Colors.blue,
                          size: baseFontSize * 1.2,
                        ),
                        SizedBox(width: paddingScale * 0.2),
                        Text(
                          "You're out of Streak Freezes!",
                          style: TextStyle(
                            fontSize: baseFontSize,
                            color: Colors.black,
                          ),
                        ),
                      ],
                    ),
                    const Icon(Icons.chevron_right, color: Colors.black),
                  ],
                ),
              ),
              SizedBox(height: paddingScale),
              // Calendar Section
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Streak Calendar',
                    style: TextStyle(
                      fontSize: baseFontSize * 1.2,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Row(
                    children: [
                      Text(
                        'November',
                        style: TextStyle(fontSize: baseFontSize),
                      ),
                      const Icon(Icons.expand_more),
                    ],
                  ),
                ],
              ),
              SizedBox(height: paddingScale * 0.5),
              // Weekday headers
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: ['Sat', 'Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri']
                    .map(
                      (day) => SizedBox(
                        width: calendarCellSize,
                        child: Center(
                          child: Text(
                            day,
                            style: TextStyle(
                              fontSize: baseFontSize * 0.8,
                              color: Colors.black54,
                            ),
                          ),
                        ),
                      ),
                    )
                    .toList(),
              ),
              // Calendar Grid - 5 rows as in the image
              GridView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                  crossAxisCount: 7,
                  childAspectRatio: 1,
                  mainAxisSpacing: paddingScale * 0.1,
                  crossAxisSpacing: paddingScale * 0.1,
                ),
                itemCount: 35, // 5 weeks x 7 days
                itemBuilder: (context, index) {
                  // Calculate day number - starting from 1
                  int day = index + 1;
                  bool isHighlighted = highlightedDays.contains(day);
                  bool isFuture = day > 21; // Assuming current up to 21
                  Color bgColor = isHighlighted
                      ? Colors.yellow[100]!
                      : Colors.transparent;
                  Color textColor = isFuture ? Colors.grey : Colors.black;

                  // For days beyond November (31+), show next month's days
                  if (day > 31) {
                    day = day - 31;
                  }

                  return GestureDetector(
                    onTap: () {}, // Add interaction if needed
                    child: Container(
                      decoration: BoxDecoration(
                        color: bgColor,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Center(
                        child: Text(
                          '$day',
                          style: TextStyle(
                            fontSize: baseFontSize,
                            color: textColor,
                            fontWeight: isHighlighted
                                ? FontWeight.bold
                                : FontWeight.normal,
                          ),
                        ),
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
