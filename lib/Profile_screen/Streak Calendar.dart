import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';

class StreakCalendarPage extends StatelessWidget {
  const StreakCalendarPage({super.key});

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final double padding = width * 0.05; // 5% عرض صفحه

    return Scaffold(
      backgroundColor: AppColors.bg,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: const Icon(Icons.arrow_back, color: Color(0xFF4A4A4A)),
        title: const Text(
          'Streak Calendar',
          style: TextStyle(
            color: Color(0xFF4A4A4A),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            // کارت بالای صفحه
            Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: _buildTopCard(width),
            ),
            SizedBox(height: width * 0.04),

            // هشدار فریز
            Padding(
              padding: EdgeInsets.symmetric(horizontal: padding),
              child: _buildFreezeAlert(width),
            ),
            SizedBox(height: width * 0.06),

            // تقویم (بدون Expanded)
            StreakCalendarWithSelector(),
          ],
        ),
      ),
    );
  }

  // بخش کارت بالای صفحه
  Widget _buildTopCard(double width) {
    return Container(
      width: double.infinity,
      height: width * 0.6, // 60% عرض صفحه
      decoration: BoxDecoration(
        image: DecorationImage(
          image: AssetImage('assets/SVG/Bannerb.png'),
          fit: BoxFit.cover,
        ),
        borderRadius: BorderRadius.circular(width * 0.06), // 6% عرض صفحه
      ),
      child: Stack(
        children: [
          Padding(
            padding: EdgeInsets.all(width * 0.05), // 5% عرض صفحه
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(height: width * 0.05), // 5% عرض صفحه
                Container(
                  padding: EdgeInsets.symmetric(
                    horizontal: width * 0.015, //.5% عرض صفحه
                    vertical: width * 0.008, // 1% عرض صفحه
                  ),
                  decoration: BoxDecoration(
                    color: const Color(0xFFFF5252),
                    borderRadius: BorderRadius.circular(width * 0.025), // 2.5%
                  ),
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.circle,
                        size: width * 0.02,
                        color: Colors.white,
                      ), // 2%
                      SizedBox(width: width * 0.015), // 1.5%
                      Text(
                        'Streak',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: width * 0.038, // 4.5% عرض صفحه (~18 در 400)
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ],
                  ),
                ),
                SizedBox(height: width * 0.02), // 2%
                Text(
                  '122 Streak',
                  style: TextStyle(
                    fontSize: width * 0.07, // 7% عرض صفحه (~28 در 400)
                    fontWeight: FontWeight.w700,
                    color: const Color(0xFF424242),
                  ),
                ),
                Text(
                  'Streak Days',
                  style: TextStyle(
                    color: const Color(0xFF757575),
                    fontSize: width * 0.04, // 4% عرض صفحه (~16 در 400)
                    fontWeight: FontWeight.w600,
                  ),
                ),
                SizedBox(height: width * 0.075), // 7.5%
                GestureDetector(
                  onTap: () {},
                  child: Image.asset(
                    'assets/SVG/Buttonw.png',
                    height: width * 0.1, // 10% عرض صفحه
                    fit: BoxFit.contain,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // بخش هشدار فریز
  Widget _buildFreezeAlert(double width) {
    return Container(
      padding: EdgeInsets.all(width * 0.03), // 4% عرض صفحه
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: const Color.fromARGB(255, 233, 233, 233),
            blurRadius: 0,
            spreadRadius: 0,
            offset: const Offset(0, 5),
          ),
        ],
        borderRadius: BorderRadius.circular(width * 0.05), // 5% عرض صفحه
      ),
      child: Row(
        children: [
          Image.asset(
            'assets/SVG/Dry-Ice.png',
            width: width * 0.125, // 12.5% عرض صفحه (~50 در 400)
            height: width * 0.125,
          ),
          SizedBox(width: width * 0.03), // 3%
          Expanded(
            child: Text(
              "You're out of Streak \n Freezes !",
              style: TextStyle(
                fontSize: width * 0.0425, // 4.25% عرض صفحه (~17 در 400)
                fontWeight: FontWeight.w700,
                color: const Color(0xFF4A4A4A),
              ),
            ),
          ),
          Icon(
            Icons.arrow_forward_ios,
            size: width * 0.04, // 4% عرض صفحه
            color: Colors.grey,
          ),
        ],
      ),
    );
  }
}

class StreakCalendarWithSelector extends StatefulWidget {
  const StreakCalendarWithSelector({super.key});

  @override
  State<StreakCalendarWithSelector> createState() =>
      _StreakCalendarWithSelectorState();
}

class _StreakCalendarWithSelectorState
    extends State<StreakCalendarWithSelector> {
  late DateTime _focusedMonth;

  @override
  void initState() {
    super.initState();
    _focusedMonth = DateTime(DateTime.now().year, DateTime.now().month, 1);
  }

  void _previousMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month - 1, 1);
    });
  }

  void _nextMonth() {
    setState(() {
      _focusedMonth = DateTime(_focusedMonth.year, _focusedMonth.month + 1, 1);
    });
  }

  String _getMonthName() {
    const months = [
      'January',
      'February',
      'March',
      'April',
      'May',
      'June',
      'July',
      'August',
      'September',
      'October',
      'November',
      'December',
    ];
    return months[_focusedMonth.month - 1];
  }

  Set<DateTime> _getStreakDates(DateTime month) {
    final lastDay = DateTime(month.year, month.month + 1, 0).day;
    final Set<DateTime> streaks = {};
    for (int i = 1; i <= 14; i++) {
      streaks.add(DateTime(month.year, month.month, i));
    }
    for (int i = 26; i <= lastDay; i++) {
      streaks.add(DateTime(month.year, month.month, i));
    }
    return streaks;
  }

  List<DateTime> _getGridDays(DateTime month) {
    final firstDay = month;
    int offset;
    switch (firstDay.weekday) {
      case 6:
        offset = 0;
        break; // Sat
      case 7:
        offset = 1;
        break; // Sun
      case 1:
        offset = 2;
        break; // Mon
      case 2:
        offset = 3;
        break; // Tue
      case 3:
        offset = 4;
        break; // Wed
      case 4:
        offset = 5;
        break; // Thu
      case 5:
        offset = 6;
        break; // Fri
      default:
        offset = 0;
    }
    final startDate = firstDay.subtract(Duration(days: offset));
    return List.generate(42, (index) => startDate.add(Duration(days: index)));
  }

  bool _isActiveDate(DateTime date, Set<DateTime> activeDates) {
    return activeDates.any(
      (d) => d.year == date.year && d.month == date.month && d.day == date.day,
    );
  }

  @override
  Widget build(BuildContext context) {
    final double width = MediaQuery.of(context).size.width;
    final activeDates = _getStreakDates(_focusedMonth);
    final gridDays = _getGridDays(_focusedMonth);

    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
        color: Colors.white,
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.06),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: EdgeInsets.only(
              top: width * 0.04,
              left: width * 0.04,
              right: width * 0.04,
            ),
            child: Align(
              alignment: Alignment.center,
              child: Text(
                'Streak Calendar',
                style: TextStyle(
                  fontSize: width * 0.07, // 7% عرض صفحه (~28 در 400)
                  fontWeight: FontWeight.w700,
                  color: const Color(0xFF2D3142),
                ),
              ),
            ),
          ),
          Padding(
            padding: EdgeInsets.all(width * 0.04), // 4% عرض صفحه
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                GestureDetector(
                  onTap: _previousMonth,
                  child: Icon(
                    Icons.chevron_left,
                    color: Colors.grey,
                    size: width * 0.07,
                  ), // 7%
                ),
                SizedBox(width: width * 0.04), // 4%
                Text(
                  _getMonthName(),
                  style: TextStyle(
                    fontSize: width * 0.045, // 4.5% (~18 در 400)
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF4A4A4A),
                  ),
                ),
                SizedBox(width: width * 0.04), // 4%
                GestureDetector(
                  onTap: _nextMonth,
                  child: Icon(
                    Icons.chevron_right,
                    color: Colors.grey,
                    size: width * 0.07,
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: width * 0.04), // 4%
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildWeekday('Sat', width),
                _buildWeekday('Sun', width),
                _buildWeekday('Mon', width),
                _buildWeekday('Tue', width),
                _buildWeekday('Wed', width),
                _buildWeekday('Thu', width),
                _buildWeekday('Fri', width),
              ],
            ),
          ),
          SizedBox(height: width * 0.04), // 4%
          Padding(
            padding: EdgeInsets.all(width * 0.04),
            child: GridView.builder(
              shrinkWrap: true, // ارتفاع بر اساس محتوا
              physics:
                  const NeverScrollableScrollPhysics(), // بدون اسکرول داخلی
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 7,
                mainAxisSpacing: width * 0.03,
                crossAxisSpacing: 0,
                childAspectRatio: 1.8,
              ),
              itemCount: gridDays.length,
              itemBuilder: (context, index) {
                final date = gridDays[index];
                final isCurrentMonth = date.month == _focusedMonth.month;
                final isActive = _isActiveDate(date, activeDates);
                final isInactiveInMonth = !isActive && isCurrentMonth;

                BorderRadius? borderRadius;
                Border? customBorder;

                if (isActive) {
                  final leftActive =
                      index % 7 != 0 &&
                      _isActiveDate(gridDays[index - 1], activeDates);
                  final rightActive =
                      index % 7 != 6 &&
                      index < gridDays.length - 1 &&
                      _isActiveDate(gridDays[index + 1], activeDates);

                  if (!leftActive && !rightActive) {
                    borderRadius = BorderRadius.circular(width * 0.05); // 5%
                  } else if (!leftActive) {
                    borderRadius = BorderRadius.horizontal(
                      left: Radius.circular(width * 0.05),
                    );
                  } else if (!rightActive) {
                    borderRadius = BorderRadius.horizontal(
                      right: Radius.circular(width * 0.05),
                    );
                  } else {
                    borderRadius = BorderRadius.zero;
                  }

                  customBorder = Border(
                    left: leftActive
                        ? BorderSide.none
                        : const BorderSide(color: Color(0xFF424242), width: 1),
                    right: rightActive
                        ? BorderSide.none
                        : const BorderSide(color: Color(0xFF424242), width: 1),
                    top: const BorderSide(color: Color(0xFF424242), width: 1),
                    bottom: const BorderSide(
                      color: Color(0xFF424242),
                      width: 1,
                    ),
                  );
                } else if (isInactiveInMonth) {
                  final leftInactive =
                      index % 7 != 0 &&
                      !_isActiveDate(gridDays[index - 1], activeDates) &&
                      gridDays[index - 1].month == _focusedMonth.month;
                  final rightInactive =
                      index % 7 != 6 &&
                      index < gridDays.length - 1 &&
                      !_isActiveDate(gridDays[index + 1], activeDates) &&
                      gridDays[index + 1].month == _focusedMonth.month;

                  if (!leftInactive && !rightInactive) {
                    borderRadius = BorderRadius.circular(width * 0.05); // 5%
                  } else if (!leftInactive) {
                    borderRadius = BorderRadius.horizontal(
                      left: Radius.circular(width * 0.05),
                    );
                  } else if (!rightInactive) {
                    borderRadius = BorderRadius.horizontal(
                      right: Radius.circular(width * 0.05),
                    );
                  } else {
                    borderRadius = BorderRadius.zero;
                  }
                  customBorder = null;
                } else {
                  borderRadius = BorderRadius.zero;
                  customBorder = null;
                }

                Color backgroundColor;
                if (isActive) {
                  backgroundColor = const Color(0xFFFFB74D);
                } else if (isInactiveInMonth) {
                  backgroundColor = const Color.fromARGB(255, 247, 240, 211);
                } else {
                  backgroundColor = Colors.transparent;
                }

                return Container(
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: backgroundColor,
                    borderRadius: borderRadius,
                    border: customBorder,
                  ),
                  child: Text(
                    date.day.toString(),
                    style: TextStyle(
                      fontSize: width * 0.04, // 4% (~16 در 400)
                      color: isCurrentMonth
                          ? const Color(0xFF424242)
                          : Colors.grey,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildWeekday(String text, double width) {
    return Text(
      text,
      style: TextStyle(
        color: Colors.grey,
        fontSize: width * 0.035, // 3.5% (~14 در 400)
        fontWeight: FontWeight.w500,
      ),
    );
  }
}
