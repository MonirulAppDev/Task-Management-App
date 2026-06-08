import 'dart:math';

import 'package:flutter/material.dart';

class GaugePainter extends CustomPainter {
  final double progress;
  final Color backgroundColor;
  final Color progressColor;

  GaugePainter({
    required this.progress,
    required this.backgroundColor,
    required this.progressColor,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height);
    // Radius should fit within width/2 and height, minus some padding
    final radius = min(size.width / 2, size.height) - 20;

    final rect = Rect.fromCircle(center: center, radius: radius);

    // Background arc (180 degrees)
    final bgPaint = Paint()
      ..color = backgroundColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24
      ..strokeCap = StrokeCap.round;

    canvas.drawArc(
      rect,
      pi, // Start angle (left side)
      pi, // Sweep angle (180 degrees)
      false,
      bgPaint,
    );

    // Progress arc
    final progressPaint = Paint()
      ..color = progressColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = 24
      ..strokeCap = StrokeCap.round;

    final sweepAngle = pi * progress;

    canvas.drawArc(rect, pi, sweepAngle, false, progressPaint);

    // Draw the handle (circle at the end of progress)
    final handlePaint = Paint()..color = progressColor;
    final handleBorderPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    // Calculate handle position using polar coordinates
    // Start angle is pi, so current angle is pi + sweepAngle
    final currentAngle = pi + sweepAngle;
    final handleX = center.dx + radius * cos(currentAngle);
    final handleY = center.dy + radius * sin(currentAngle);
    final handleCenter = Offset(handleX, handleY);

    canvas.drawCircle(handleCenter, 14, handleBorderPaint);
    canvas.drawCircle(handleCenter, 14, handlePaint);
  }

  @override
  bool shouldRepaint(covariant GaugePainter oldDelegate) {
    return oldDelegate.progress != progress ||
        oldDelegate.backgroundColor != backgroundColor ||
        oldDelegate.progressColor != progressColor;
  }
}
