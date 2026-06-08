import 'dart:math';
import 'package:flutter/material.dart';
import 'chart_segment.dart';

class DonutChartPainter extends CustomPainter {
  final List<ChartSegment> segments;
  final double strokeWidth;

  DonutChartPainter({required this.segments, this.strokeWidth = 16});

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);
    final radius = (size.width - strokeWidth) / 2;

    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = strokeWidth
      ..strokeCap = StrokeCap.butt;

    double total = 0;
    for (var segment in segments) {
      total += segment.value;
    }

    if (total == 0) return;

    double startAngle = -pi / 2; // Start from top
    const gap = 0.08; // Gap between segments in radians

    for (var segment in segments) {
      final sweepAngle = (segment.value / total) * (2 * pi) - gap;
      
      paint.color = segment.color;
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: radius),
        startAngle + gap / 2,
        sweepAngle,
        false,
        paint,
      );

      startAngle += sweepAngle + gap;
    }
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => true;
}
