import 'package:flutter/material.dart';

class FeedbackSheet extends StatelessWidget {
  final String title;
  final String message;
  final Color textColor;
  final Color bgColor;
  final String buttonImage;
  final VoidCallback onAction;

  const FeedbackSheet({
    super.key,
    required this.title,
    required this.message,
    required this.textColor,
    required this.bgColor,
    required this.buttonImage,
    required this.onAction,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      clipBehavior: Clip.none,
      children: [
        Container(
          width: double.infinity,
          padding: const EdgeInsets.fromLTRB(24, 46, 24, 30),
          decoration: BoxDecoration(
            color: bgColor,
            borderRadius: const BorderRadius.vertical(top: Radius.circular(30)),
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: textColor,
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                message,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 25),
              GestureDetector(onTap: onAction, child: Image.asset(buttonImage)),
            ],
          ),
        ),
        Positioned(
          top: -40,
          left: 24,
          child: Image.asset('assets/images/avatar.png', width: 80, height: 80),
        ),
      ],
    );
  }
}
