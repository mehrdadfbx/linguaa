import 'package:flutter/material.dart';

class ActionButtons extends StatelessWidget {
  final VoidCallback onNext;
  final VoidCallback onSpeak;

  const ActionButtons({super.key, required this.onNext, required this.onSpeak});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: onNext,
          child: Image.asset('assets/images/btn_copy.png', height: 65),
        ),
        const SizedBox(width: 20),
        GestureDetector(
          onTap: onSpeak,
          child: Image.asset('assets/images/btn_speak.png', height: 65),
        ),
        const SizedBox(width: 20),
        Image.asset('assets/images/btn_slow.png', height: 65),
      ],
    );
  }
}
