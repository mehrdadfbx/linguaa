import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';

class WelcomeScreen extends StatelessWidget {
  const WelcomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: Column(
        children: [
          /// ===================== هدر =====================
          SizedBox(
            height: 380,
            width: double.infinity,
            child: Stack(
              children: [
                /// بک‌گراند آبی + شکل‌های بالا
                Positioned.fill(
                  child: SvgPicture.asset(
                    'assets/SVG/WelcomHeader.svg',
                    fit: BoxFit.cover,
                  ),
                ),

                /// کاراکتر وسط هدر
                Align(
                  alignment: Alignment.bottomCenter,
                  child: SvgPicture.asset(
                    'assets/SVG/SmileGroup.svg',
                    width: 180,
                  ),
                ),
              ],
            ),
          ),

          /// ===================== متن خوش‌آمد =====================
          const SizedBox(height: 20),

          const Text("👋", style: TextStyle(fontSize: 38)),

          const SizedBox(height: 10),

          const Text(
            "Welcome to Lingua!",
            textAlign: TextAlign.center,
            style: TextStyle(
              fontFamily: "Nunito",
              fontSize: 26,
              fontWeight: FontWeight.w900,
              color: Colors.black87,
            ),
          ),

          const SizedBox(height: 12),

          const Padding(
            padding: EdgeInsets.symmetric(horizontal: 40),
            child: Text(
              "Glad you're here! Let's make learning languages fun, easy, "
              "and full of little “aha!” moments together.",
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 15,
                height: 1.5,
                color: Colors.black54,
              ),
            ),
          ),

          const SizedBox(height: 30),

          /// ===================== دکمه Let’s Go =====================
          GestureDetector(
            onTap: () {
              // اکشن دکمه
            },
            child: Stack(
              alignment: Alignment.center,
              children: [
                SvgPicture.asset('assets/SVG/LetsButton.svg', width: 150),
                const Text(
                  "Let’s Go →",
                  style: TextStyle(
                    fontSize: 16,
                    color: Colors.white,
                    fontFamily: "Nunito",
                    fontWeight: FontWeight.w800,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
