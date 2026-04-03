import 'package:flutter/material.dart';

class AppProgressBar extends StatelessWidget {
  final double progress;

  const AppProgressBar({super.key, required this.progress});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final fillWidth = constraints.maxWidth * progress;

        return Stack(
          children: [
            Container(
              width: constraints.maxWidth,
              height: 16,
              decoration: BoxDecoration(
                color: const Color(0xFFFBE4D5),
                borderRadius: BorderRadius.circular(20),
              ),
            ),
            Container(
              width: fillWidth,
              height: 16,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                gradient: const LinearGradient(
                  colors: [Colors.orange, Colors.pink],
                ),
              ),
            ),
          ],
        );
      },
    );
  }
}
