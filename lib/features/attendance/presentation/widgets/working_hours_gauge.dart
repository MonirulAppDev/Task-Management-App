import 'package:flutter/material.dart';
import 'gauge_painter.dart';

class WorkingHoursGauge extends StatelessWidget {
  const WorkingHoursGauge({
    super.key,
    required this.progress,
    required this.child,
  });

  final double progress; // 0.0 to 1.0
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 180, // Approximate height for the semi-circle
      width: double.infinity,
      child: Stack(
        alignment: Alignment.bottomCenter,
        children: [
          CustomPaint(
            size: const Size(double.infinity, 180),
            painter: GaugePainter(
              progress: progress.clamp(0.0, 1.0),
              backgroundColor: const Color(0xFFE8EAF6), // Light blueish grey
              progressColor: const Color(0xFFFF5722), // Deep orange
            ),
          ),
          Positioned(
            bottom: 20,
            child: child,
          ),
        ],
      ),
    );
  }
}
