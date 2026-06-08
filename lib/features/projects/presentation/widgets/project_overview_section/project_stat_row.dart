import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class ProjectStatRow extends StatelessWidget {
  final List<Map<String, dynamic>> stats;

  const ProjectStatRow({super.key, required this.stats});

  @override
  Widget build(BuildContext context) {
    return Wrap(
      spacing: 16,
      runSpacing: 12,
      children: stats.map((stat) {
        final color = stat['color'] as Color;
        return Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(
                color: color.withValues(alpha: 0.2),
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Container(
                width: 6,
                height: 6,
                decoration: BoxDecoration(
                  color: color,
                  shape: BoxShape.circle,
                ),
              ),
            ),
            const SizedBox(width: 6),
            Text(
              stat['label'] as String,
              style: TextStyle(
                color: context.isDarkMode ? Colors.white70 : const Color(0xFF636E72),
                fontSize: 10,
                fontWeight: FontWeight.w900,
                letterSpacing: 0.5,
              ),
            ),
            const SizedBox(width: 8),
            Text(
              stat['value'] as String,
              style: TextStyle(
                color: context.isDarkMode ? Colors.white : const Color(0xFF2D3436),
                fontSize: 12,
                fontWeight: FontWeight.w900,
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}
