import 'dart:math' as math;

import 'package:flutter/material.dart';

class WavyRoadPainter extends CustomPainter {
  final int waveCount;

  WavyRoadPainter({this.waveCount = 10});

  @override
  void paint(Canvas canvas, Size size) {
    final double roadWidth = size.width * 0.8;
    final double amplitude = size.width * 0.9;

    final Path centerPath = _createCenterPath(
      size,
      amplitude,
      waveCount: waveCount,
    );

    // shadow
    final shadowPaint = Paint()
      ..color = Colors.black.withOpacity(0.2)
      ..style = PaintingStyle.stroke
      ..strokeWidth = roadWidth
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 8)
      ..strokeCap = StrokeCap.round;

    canvas.save();
    canvas.translate(4, 4);
    canvas.drawPath(centerPath, shadowPaint);
    canvas.restore();

    // road
    final roadPaint = Paint()
      ..color = const Color(0xFFF9F7CF)
      ..style = PaintingStyle.stroke
      ..strokeWidth = roadWidth
      ..strokeCap = StrokeCap.round;

    canvas.drawPath(centerPath, roadPaint);

    // dashed center
    final dashPaint = Paint()
      ..color = const Color(0xFFD4AF37)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    const double dashLength = 10;
    const double gapLength = 15;

    for (final metric in centerPath.computeMetrics()) {
      double distance = 0;
      while (distance < metric.length) {
        final end = math.min(distance + dashLength, metric.length);
        canvas.drawPath(metric.extractPath(distance, end), dashPaint);
        distance += dashLength + gapLength;
      }
    }
  }

  Path _createCenterPath(
    Size size,
    double amplitude, {
    required int waveCount,
  }) {
    final Path path = Path();
    final double halfWidth = size.width / 2;
    final double waveHeight = size.height / waveCount;

    path.moveTo(halfWidth, 0);

    for (int i = 0; i < waveCount; i++) {
      final bool toRight = i.isEven;
      final double controlX = halfWidth + (toRight ? amplitude : -amplitude);
      final double controlY = waveHeight * (i + 0.5);
      final double endY = waveHeight * (i + 1);

      path.quadraticBezierTo(controlX, controlY, halfWidth, endY);
    }

    return path;
  }

  @override
  bool shouldRepaint(covariant WavyRoadPainter oldDelegate) =>
      oldDelegate.waveCount != waveCount;
}
