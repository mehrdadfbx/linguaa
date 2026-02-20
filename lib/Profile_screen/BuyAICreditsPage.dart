import 'package:flutter/material.dart';
import 'package:lingua/constants/app_colors.dart';

// مسیر تصویر شعله (بالای کارت)
const String flameImagePath = 'assets/SVG/List.png';

// مسیر تصویر کنار اعداد (می‌توانید تغییر دهید)
const String creditIconPath = 'assets/SVG/streak1.png';

// ویجت اختصاصی برای هر گزینه خرید
class CreditOptionWidget extends StatefulWidget {
  final String amount;
  final String freeAmount; // مقدار عددی (مثلاً "+35")
  final String price;
  final double Function(double) scale;
  final bool isSelected;
  final VoidCallback onTap;
  final String freeLabel; // متن ثابت "Free Credits"
  final String? iconPath; // مسیر تصویر کنار عدد (اختیاری)

  const CreditOptionWidget({
    super.key,
    required this.amount,
    required this.freeAmount,
    required this.price,
    required this.scale,
    required this.isSelected,
    required this.onTap,
    this.freeLabel = 'Free Credits',
    this.iconPath,
  });

  @override
  State<CreditOptionWidget> createState() => _CreditOptionWidgetState();
}

class _CreditOptionWidgetState extends State<CreditOptionWidget> {
  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: widget.onTap,
      child: Container(
        padding: EdgeInsets.symmetric(
          vertical: widget.scale(12),
          horizontal: widget.scale(8),
        ),
        decoration: BoxDecoration(
          color: widget.isSelected ? AppColors.primary100 : AppColors.bg,
          borderRadius: BorderRadius.circular(widget.scale(12)),
          boxShadow: [
            BoxShadow(
              color: widget.isSelected
                  ? Colors.green.withOpacity(0.9)
                  : Colors.grey.withOpacity(0.2),
              blurRadius: widget.scale(0),
              offset: Offset(0, 2),
            ),
          ],
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // تصویر بالای عدد
            if (widget.iconPath != null)
              Padding(
                padding: EdgeInsets.only(bottom: widget.scale(0)),
                child: Image.asset(
                  widget.iconPath!,
                  width: widget.scale(20), // اندازه کمی بزرگتر
                  height: widget.scale(20),
                  fit: BoxFit.contain,
                ),
              ),
            // عدد بزرگ
            Text(
              widget.amount,
              style: TextStyle(
                fontSize: widget.scale(20),
                fontWeight: FontWeight.bold,
                color: Colors.black,
              ),
            ),
            SizedBox(height: widget.scale(4)),
            // متن ثابت "Free Credits"
            Text(
              widget.freeLabel,
              style: TextStyle(
                fontSize: widget.scale(12),
                color: Colors.green.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            // مقدار عددی (مثلاً +35)
            Text(
              widget.freeAmount,
              style: TextStyle(
                fontSize: widget.scale(12),
                color: Colors.green.shade700,
                fontWeight: FontWeight.w600,
              ),
            ),
            SizedBox(height: widget.scale(10)),
            // قیمت
            Text(
              widget.price,
              style: TextStyle(
                fontSize: widget.scale(16),
                color: Colors.green,
                fontWeight: FontWeight.w700,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class BuyAICreditsPage extends StatefulWidget {
  const BuyAICreditsPage({super.key});

  @override
  State<BuyAICreditsPage> createState() => _BuyAICreditsPageState();
}

class _BuyAICreditsPageState extends State<BuyAICreditsPage> {
  int _selectedOptionIndex = 0; // 0: 100, 1: 240, 2: 1000

  @override
  Widget build(BuildContext context) {
    final Size screenSize = MediaQuery.of(context).size;
    final double scaleFactor = screenSize.width / 375.0;
    double s(double value) => value * scaleFactor;

    return Scaffold(
      appBar: AppBar(
        backgroundColor: AppColors.primary700,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.white, size: s(24)),
          onPressed: () => Navigator.pop(context),
        ),
        title: Text(
          'Buy AI Credits',
          style: TextStyle(
            color: Colors.white,
            fontSize: s(18),
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
      ),
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(color: AppColors.primary700),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // جایگزینی بخش مربوط به روباه و متن در BuyAICreditsPage
              SizedBox(height: s(20)),
              Center(
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    // تصویر روباه در سمت چپ
                    Image.asset(
                      'assets/SVG/fox.png',
                      width: s(130),
                      height: s(130),
                      fit: BoxFit.contain,
                    ),
                    SizedBox(width: s(15)), // فاصله بین تصویر و متن
                    // ستون متون در سمت راست
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'GET UNLIMITED',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: s(22),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        Text(
                          'ACCESS',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: s(22),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: s(8)),
                        // کانتینر نارنجی برای VIP
                        // جایگزینی کانتینر VIP با این قطعه کد
                        Container(
                          clipBehavior: Clip.none,
                          decoration: BoxDecoration(
                            color: Colors.orange,
                            borderRadius: BorderRadius.circular(s(20)),
                          ),
                          child: Stack(
                            clipBehavior: Clip.none,
                            children: [
                              Padding(
                                padding: EdgeInsets.only(
                                  left: s(
                                    28,
                                  ), // فاصله از چپ (فضای کافی برای تصویر)
                                  top: s(0),
                                  bottom: s(0),
                                  right: s(10), // فاصله کم از راست (اختیاری)
                                ),
                                child: Text(
                                  'VIP',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: s(15),
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              // تصویر تاج در سمت چپ با بیرون‌زدگی
                              Positioned(
                                left: -s(9), // بیرون‌زدگی از لبه چپ
                                top: -s(8), // بیرون‌زدگی از بالا
                                bottom: -s(7), // بیرون‌زدگی از پایین
                                child: Image.asset(
                                  'assets/SVG/taj1.png', // مسیر تصویر خود را ثابت نگه دارید
                                  width: s(32),
                                  height: s(32),
                                  fit: BoxFit.contain,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              SizedBox(height: s(30)),
              Container(
                margin: EdgeInsets.symmetric(horizontal: s(20)),
                padding: EdgeInsets.all(s(20)),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(s(20)),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.2),
                      spreadRadius: s(0),
                      blurRadius: s(0),
                      offset: Offset(3, s(4)),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Image.asset(
                      flameImagePath,
                      width: s(60),
                      height: s(60),
                      fit: BoxFit.contain,
                    ),
                    SizedBox(height: s(8)),
                    Text(
                      'Premium Video credits',
                      style: TextStyle(
                        fontSize: s(20),
                        fontWeight: FontWeight.bold,
                        color: Colors.black,
                      ),
                    ),
                    SizedBox(height: s(20)),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Expanded(
                          child: CreditOptionWidget(
                            amount: '100',
                            freeAmount: '+35',
                            price: '\$300',
                            scale: s,
                            isSelected: _selectedOptionIndex == 0,
                            onTap: () =>
                                setState(() => _selectedOptionIndex = 0),
                            iconPath: creditIconPath,
                          ),
                        ),
                        SizedBox(width: s(10)),
                        Expanded(
                          child: CreditOptionWidget(
                            amount: '2400',
                            freeAmount: '+350',
                            price: '\$450',
                            scale: s,
                            isSelected: _selectedOptionIndex == 1,
                            onTap: () =>
                                setState(() => _selectedOptionIndex = 1),
                            iconPath: creditIconPath,
                          ),
                        ),
                        SizedBox(width: s(10)),
                        Expanded(
                          child: CreditOptionWidget(
                            amount: '1000',
                            freeAmount: '+2000',
                            price: '\$1000',
                            scale: s,
                            isSelected: _selectedOptionIndex == 2,
                            onTap: () =>
                                setState(() => _selectedOptionIndex = 2),
                            iconPath: creditIconPath,
                          ),
                        ),
                      ],
                    ),
                    SizedBox(height: s(30)),
                    Center(
                      child: GestureDetector(
                        onTap: () {
                          // هندل خرید با گزینه انتخاب شده
                        },
                        child: Image.asset(
                          'assets/SVG/Buttonbuy.png',
                          width: s(150),
                          height: s(50),
                          fit: BoxFit.contain,
                        ),
                      ),
                    ),
                    SizedBox(height: s(10)),
                  ],
                ),
              ),
              SizedBox(height: s(20)),
            ],
          ),
        ),
      ),
    );
  }
}
