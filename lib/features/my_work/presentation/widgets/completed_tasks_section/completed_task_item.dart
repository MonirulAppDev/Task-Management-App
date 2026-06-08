import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class CompletedTaskItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String date;

  const CompletedTaskItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.date,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final fadedColor = isDark ? Colors.white38 : Colors.black45;
    final subtitleColor = isDark ? Colors.white24 : Colors.black38;

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 2, right: 12),
            padding: const EdgeInsets.all(4),
            decoration: const BoxDecoration(
              color: Color(0xFFE8F6F3), // Light mint green
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.check_circle_outline,
              size: 16,
              color: Color(0xFF108960), // Studio Dhaka green
            ),
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: fadedColor,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: subtitleColor,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Text(
            date.replaceFirst(' ', '\n'),
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 12,
              fontWeight: FontWeight.w600,
              color: subtitleColor,
              height: 1.2,
            ),
          ),
        ],
      ),
    );
  }
}
