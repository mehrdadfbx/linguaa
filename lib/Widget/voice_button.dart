import 'package:flutter/material.dart';

class VoiceButton extends StatelessWidget {
  final bool isListening;
  final bool isWrong;
  final VoidCallback onTap;

  const VoiceButton({
    super.key,
    required this.isListening,
    required this.isWrong,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    String image;

    if (isListening) {
      image = 'assets/images/ButtonVoiceCorrect.png';
    } else if (isWrong) {
      image = 'assets/images/ButtonVoiceMistake.png';
    } else {
      image = 'assets/images/ButtonVoice1.png';
    }

    return GestureDetector(
      onTap: onTap,
      child: SizedBox(width: 100, child: Image.asset(image)),
    );
  }
}
