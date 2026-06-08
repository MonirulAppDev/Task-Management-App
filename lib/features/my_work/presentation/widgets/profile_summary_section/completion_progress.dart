import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class CompletionProgress extends StatelessWidget {
  final double percentage;

  const CompletionProgress({super.key, required this.percentage});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Column(
      children: [
        SizedBox(
          width: 80,
          height: 80,
          child: Stack(
            fit: StackFit.expand,
            children: [
              CircularProgressIndicator(
                value: 1.0,
                strokeWidth: 6,
                valueColor: AlwaysStoppedAnimation<Color>(
                  isDark ? Colors.white10 : Colors.white.withValues(alpha: 0.6),
                ),
              ),
              CircularProgressIndicator(
                value: percentage,
                strokeWidth: 6,
                strokeCap: StrokeCap.round,
                valueColor: const AlwaysStoppedAnimation<Color>(
                  Color(0xFF10B981),
                ),
              ),
              Center(
                child: Text(
                  '${(percentage * 100).toInt()}%',
                  style: TextStyle(
                    fontSize: 20,
                    fontFamily: 'serif',
                    color: isDark ? Colors.white : const Color(0xFF2D3436),
                  ),
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 16),
        Text(
          'COMPLETION',
          style: TextStyle(
            fontSize: 10,
            fontWeight: FontWeight.w800,
            letterSpacing: 1.2,
            color: isDark ? Colors.white60 : Colors.black54,
          ),
        ),
      ],
    );
  }
}
