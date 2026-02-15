import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';

class WavyRoadPainter extends CustomPainter {
  final int waveCount;

  WavyRoadPainter({this.waveCount = 10});

  @override
  void paint(Canvas canvas, Size size) {
    final double roadWidth = size.width * 0.9;

    final Path centerPath = createCenterPath(size);

    // shadow
    final shadowPaint = Paint()
      ..color = const Color.fromARGB(55, 183, 174, 0)
      ..style = PaintingStyle.stroke
      ..strokeWidth = roadWidth
      ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 1.5)
      ..strokeCap = StrokeCap.round;

    canvas.save();
    canvas.translate(3, 6);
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
      ..color = const Color.fromARGB(185, 212, 175, 55)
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

  // اضافه کن به کلاس WavyRoadPainter
  List<Tangent> calculateTangentsBySpacingGlobal(
    Size size, {
    double spacing = 150.0,
  }) {
    final Path path = createCenterPath(size);
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return [];

    // طول کل مسیر
    double totalLength = 0;
    for (final m in metrics) {
      totalLength += m.length;
    }
    if (totalLength <= 0) return [];

    final List<Tangent> tangents = [];

    // نمونه‌برداری روی طول کل مسیر: 0, spacing, 2*spacing, ...
    for (double dist = 0.0; dist <= totalLength; dist += spacing) {
      double acc = 0;
      for (final m in metrics) {
        if (acc + m.length >= dist) {
          final double local = (dist - acc).clamp(0.0, m.length);
          final Tangent? t = m.getTangentForOffset(local);
          if (t != null) tangents.add(t);
          break;
        } else {
          acc += m.length;
        }
      }
    }

    // تضمین کنیم نقطهٔ انتهای مسیر هم باشد (در صورتی که فاصله ها دقیق روی انتها قرار نگرفته باشند)
    final Tangent? endT = metrics.last.getTangentForOffset(metrics.last.length);
    if (endT != null) {
      if (tangents.isEmpty ||
          (tangents.last.position - endT.position).distance > 1.0) {
        tangents.add(endT);
      }
    }

    return tangents;
  }

  /// مسیر اصلی
  Path createCenterPath(Size size) {
    final double amplitude = size.width * 0.9;
    final double halfWidth = size.width / 2;
    final double waveHeight = size.height / waveCount;

    final Path path = Path()..moveTo(halfWidth, 0);

    for (int i = 0; i < waveCount; i++) {
      final bool toRight = i.isOdd;
      final double controlX = halfWidth + (toRight ? amplitude : -amplitude);
      final double controlY = waveHeight * (i + 0.5);
      final double endY = waveHeight * (i + 1);

      path.quadraticBezierTo(controlX, controlY, halfWidth, endY);
    }

    return path;
  }

  /// ⬅️ متد اصلی مورد استفاده UI
  /// پخش مرحله‌ها از اول تا آخر مسیر با فاصله ثابت
  List<Tangent> calculateTangentsBySpacing(Size size, {double spacing = 140}) {
    final Path path = createCenterPath(size);
    final metrics = path.computeMetrics().toList();
    if (metrics.isEmpty) return [];

    final List<Tangent> result = [];

    for (final metric in metrics) {
      for (double d = 0; d <= metric.length; d += spacing) {
        final t = metric.getTangentForOffset(d);
        if (t != null) result.add(t);
      }
    }

    return result;
  }

  @override
  bool shouldRepaint(covariant WavyRoadPainter oldDelegate) =>
      oldDelegate.waveCount != waveCount;
}
