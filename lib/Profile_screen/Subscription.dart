import 'package:flutter/material.dart';
import 'package:lingua/Profile_screen/BuyAICreditsPage.dart';
import 'package:lingua/constants/app_colors.dart';

class SubscriptionScreen extends StatefulWidget {
  const SubscriptionScreen({super.key});

  @override
  State<SubscriptionScreen> createState() => _SubscriptionScreenState();
}

class _SubscriptionScreenState extends State<SubscriptionScreen> {
  int selectedDuration = 12; // 1 or 12 months – 1 → index 0, 12 → index 1
  int selectedPlanIndex = 0;
  late PageController _pageController;

  final List<Map<String, dynamic>> plans = [
    {
      "title": "General English",
      "imagePath": "assets/SVG/Other.png",
      "hasDiscount": true,
      "discountPercent": 40,
      "price1Month": 29.99,
      "price12Month": 17.99,
    },
    {
      "title": "Travel English",
      "imagePath": "assets/SVG/Travel.png",
      "hasDiscount": false,
      "discountPercent": null,
      "price1Month": 24.99,
      "price12Month": 24.99,
    },
    {
      "title": "Business English",
      "imagePath": "assets/SVG/Job.png",
      "hasDiscount": false,
      "discountPercent": 20,
      "price1Month": 34.99,
      "price12Month": 27.99,
    },
    {
      "title": "IELTS Pack",
      "imagePath": "assets/SVG/headphone.png",
      "hasDiscount": false,
      "discountPercent": null,
      "price1Month": 39.99,
      "price12Month": 39.99,
    },
    {
      "title": "TOEFL Pack",
      "imagePath": "assets/SVG/headphone.png",
      "hasDiscount": false,
      "discountPercent": 10,
      "price1Month": 39.99,
      "price12Month": 35.99,
    },
  ];

  @override
  void initState() {
    super.initState();
    _pageController = PageController(
      initialPage: selectedDuration == 12 ? 1 : 0,
      viewportFraction: 0.9, // مقدار دلخواه (کمتر از ۱)
    );
  }

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final mq = MediaQuery.of(context);
    final width = mq.size.width;
    final baseWidth = 390.0;
    final scale = width / baseWidth;
    double s(double size) => size * scale;

    // Height for the PageView so it exactly fits the 5 plan items
    double pageViewHeight = plans.length * s(80) + s(40);

    return Scaffold(
      backgroundColor: const Color(0xffF4F6F5),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Header
              Container(
                width: double.infinity,
                padding: EdgeInsets.symmetric(
                  horizontal: s(16),
                  vertical: s(14),
                ),
                color: Colors.white,
                child: Row(
                  children: [
                    Icon(Icons.arrow_back, size: s(18)),
                    Expanded(
                      child: Center(
                        child: Text(
                          "Subscription",
                          style: TextStyle(
                            fontSize: s(18),
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ),
                    ),
                    SizedBox(width: s(18)),
                  ],
                ),
              ),
              SizedBox(height: s(15)),

              // Duration Toggle (pill shape, animated)
              Container(
                margin: EdgeInsets.symmetric(horizontal: s(20)),
                padding: EdgeInsets.all(s(6)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(s(30)),
                ),
                child: LayoutBuilder(
                  builder: (context, constraints) {
                    final double buttonWidth = constraints.maxWidth / 2;
                    return Stack(
                      children: [
                        AnimatedPositioned(
                          duration: const Duration(milliseconds: 200),
                          curve: Curves.easeInOut,
                          left: selectedDuration == 1 ? 0 : buttonWidth,
                          child: Container(
                            width: buttonWidth,
                            height: s(45),
                            decoration: BoxDecoration(
                              color: AppColors.primary700,
                              borderRadius: BorderRadius.circular(s(30)),
                            ),
                          ),
                        ),
                        Row(
                          children: [
                            _toggleButton('1 month', 1, s),
                            _toggleButton('12 months', 12, s),
                          ],
                        ),
                      ],
                    );
                  },
                ),
              ),
              SizedBox(height: s(10)),

              // Swipeable plan list (PageView)
              Container(
                margin: EdgeInsets.symmetric(horizontal: s(20)),
                padding: EdgeInsets.all(
                  s(12),
                ), // کاهش padding برای جا دادن حاشیهٔ صفحات
                decoration: BoxDecoration(
                  color: AppColors.primary200,
                  borderRadius: BorderRadius.circular(s(20)),
                ),
                child: SizedBox(
                  height: pageViewHeight,
                  child: PageView(
                    controller: _pageController,
                    onPageChanged: (index) {
                      setState(() {
                        selectedDuration = index == 0 ? 1 : 12;
                      });
                    },
                    clipBehavior:
                        Clip.hardEdge, // Change this to fix the lingering issue
                    children: [
                      Container(
                        margin: EdgeInsets.symmetric(
                          horizontal: s(8),
                        ), // حاشیه برای فاصله
                        child: _buildPlanColumn(false, s),
                      ),
                      Container(
                        margin: EdgeInsets.symmetric(horizontal: s(8)),
                        child: _buildPlanColumn(true, s),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: s(15)),

              // Premium Card (unchanged)
              GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(builder: (context) => BuyAICreditsPage()),
                  );
                },
                child: Container(
                  margin: EdgeInsets.symmetric(horizontal: s(20)),
                  constraints: BoxConstraints(minHeight: s(190)),
                  decoration: BoxDecoration(
                    boxShadow: [
                      BoxShadow(
                        color: const Color(0xff21D07A).withOpacity(0.6),
                        blurRadius: s(18),
                        offset: Offset(0, s(5)),
                      ),
                    ],
                    gradient: const LinearGradient(
                      colors: [Color(0xff1EB980), Color(0xff21D07A)],
                    ),
                    borderRadius: BorderRadius.circular(s(24)),
                  ),
                  clipBehavior: Clip.hardEdge,
                  child: Stack(
                    children: [
                      Padding(
                        padding: EdgeInsets.all(s(12)),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              "Upgrade to AI\nTutor Premium",
                              style: TextStyle(
                                fontSize: s(16),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                            SizedBox(height: s(10)),
                            _premiumBullet("Voice Conversations", s),
                            _premiumBullet("Instant Feedback", s),
                            _premiumBullet("Exam Simulation", s),
                            SizedBox(height: s(10)),
                            Text(
                              "\$39.99",
                              style: TextStyle(
                                fontSize: s(18),
                                fontWeight: FontWeight.bold,
                                color: Colors.white,
                              ),
                            ),
                          ],
                        ),
                      ),
                      Positioned(
                        bottom: -s(20),
                        right: 0,
                        child: Stack(
                          children: [
                            Image.asset(
                              'assets/SVG/chaman.png',
                              width: s(200),
                              height: s(200),
                              fit: BoxFit.contain,
                            ),
                            Positioned(
                              bottom: s(0),
                              right: s(5),
                              child: Image.asset(
                                'assets/SVG/taj.png',
                                width: s(150),
                                height: s(150),
                                fit: BoxFit.contain,
                              ),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: s(15)),
            ],
          ),
        ),
      ),
    );
  }

  Widget _toggleButton(String title, int value, double Function(double) s) {
    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: () {
          setState(() {
            selectedDuration = value;
          });
          _pageController.animateToPage(
            value == 1 ? 0 : 1,
            duration: const Duration(milliseconds: 200),
            curve: Curves.easeInOut,
          );
        },
        child: Container(
          height: s(45),
          alignment: Alignment.center,
          child: Text(
            title,
            style: TextStyle(
              fontSize: s(14),
              fontWeight: FontWeight.w600,
              color: selectedDuration == value
                  ? Colors.white
                  : const Color.fromARGB(221, 145, 145, 145),
            ),
          ),
        ),
      ),
    );
  }

  // Builds the whole column of plans for a given duration (monthly or yearly)
  Widget _buildPlanColumn(bool isYearly, double Function(double) s) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "Choose your plan :",
          style: TextStyle(fontSize: s(15), fontWeight: FontWeight.w700),
        ),
        SizedBox(height: s(16)),
        ...List.generate(plans.length, (index) {
          return _planItem(index, isYearly, s);
        }),
      ],
    );
  }

  Widget _planItem(int index, bool isYearly, double Function(double) s) {
    final isSelected = selectedPlanIndex == index;
    final plan = plans[index];
    final hasDiscount = plan["hasDiscount"] as bool;
    final discountPercent = plan["discountPercent"] as int?;

    final price1 = (plan["price1Month"] as num).toDouble();
    final price12 = (plan["price12Month"] as num).toDouble();

    final double mainPrice = isYearly ? price12 : price1;
    final double? strikethroughPrice = isYearly && hasDiscount ? price1 : null;
    final bool showBadge = isYearly && hasDiscount && discountPercent != null;

    final String? imagePath = plan["imagePath"] as String?;

    Color shadowColor;
    if (!isSelected) {
      shadowColor = const Color.fromARGB(255, 212, 212, 212);
    } else {
      shadowColor = hasDiscount ? Colors.red : Colors.green;
    }

    return GestureDetector(
      onTap: () => setState(() => selectedPlanIndex = index),
      child: Container(
        margin: EdgeInsets.only(bottom: s(12)),
        padding: EdgeInsets.symmetric(horizontal: s(16), vertical: s(20)),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(s(16)),
          boxShadow: [
            BoxShadow(
              color: shadowColor.withOpacity(0.8),
              blurRadius: s(0),
              offset: Offset(0, s(4)),
            ),
          ],
        ),
        child: Stack(
          clipBehavior: Clip.none,
          children: [
            Row(
              children: [
                if (imagePath != null && imagePath.isNotEmpty)
                  Image.asset(
                    imagePath,
                    width: s(28),
                    height: s(28),
                    fit: BoxFit.contain,
                    errorBuilder: (context, error, stackTrace) => Icon(
                      Icons.broken_image,
                      size: s(24),
                      color: Colors.grey,
                    ),
                  )
                else
                  Icon(Icons.image, size: s(24), color: Colors.grey),
                SizedBox(width: s(12)),
                Expanded(
                  child: Text(
                    plan["title"],
                    style: TextStyle(
                      fontSize: s(14),
                      fontWeight: FontWeight.w500,
                    ),
                  ),
                ),
                if (strikethroughPrice != null)
                  Padding(
                    padding: EdgeInsets.only(right: s(6)),
                    child: Text(
                      "\$${strikethroughPrice.toStringAsFixed(2)}",
                      style: TextStyle(
                        fontSize: s(12),
                        color: Colors.grey,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                  ),
                Text(
                  "\$${mainPrice.toStringAsFixed(2)}",
                  style: TextStyle(
                    fontSize: s(14),
                    fontWeight: FontWeight.bold,
                    color: Colors.green,
                  ),
                ),
              ],
            ),
            if (showBadge)
              Positioned(
                top: -(s(14) + s(21) / 2),
                right: -s(0),
                child: _buildDiscountBadge(discountPercent, s),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDiscountBadge(int percent, double Function(double) s) {
    return Container(
      width: s(55),
      height: s(21),
      decoration: BoxDecoration(
        color: Colors.red,
        borderRadius: BorderRadius.circular(s(10)),
      ),
      alignment: Alignment.center,
      child: Text(
        '$percent% OFF',
        style: TextStyle(
          color: Colors.white,
          fontSize: s(10),
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  Widget _premiumBullet(String text, double Function(double) s) {
    return Padding(
      padding: EdgeInsets.only(bottom: s(4)),
      child: Row(
        children: [
          Icon(Icons.check, color: Colors.white, size: s(16)),
          SizedBox(width: s(8)),
          Text(
            text,
            style: TextStyle(fontSize: s(10), color: Colors.white),
          ),
        ],
      ),
    );
  }
}
