import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class CurrentTaskItem extends StatelessWidget {
  final String title;
  final String subtitle;
  final String priority; // 'high', 'medium', 'low'
  final String status;   // 'Overdue' etc.
  final Color dotColor;

  const CurrentTaskItem({
    super.key,
    required this.title,
    required this.subtitle,
    required this.priority,
    required this.status,
    this.dotColor = const Color(0xFFEF4444), // red-500
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    Color priorityColor;
    Color priorityBgColor;
    if (priority.toLowerCase() == 'high') {
      priorityColor = const Color(0xFFE11D48); // Rose 600
      priorityBgColor = const Color(0xFFFFE4E6); // Rose 100
    } else if (priority.toLowerCase() == 'medium') {
      priorityColor = const Color(0xFFD97706); // Amber 600
      priorityBgColor = const Color(0xFFFEF3C7); // Amber 100
    } else {
      priorityColor = const Color(0xFF059669); // Emerald 600
      priorityBgColor = const Color(0xFFD1FAE5); // Emerald 100
    }

    Color statusColor = const Color(0xFFE11D48);
    Color statusBgColor = const Color(0xFFFFE4E6);

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            margin: const EdgeInsets.only(top: 4, right: 12),
            width: 16,
            height: 16,
            decoration: BoxDecoration(
              color: dotColor.withValues(alpha: 0.2),
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                color: dotColor,
                shape: BoxShape.circle,
              ),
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
                    fontWeight: FontWeight.bold,
                    color: isDark ? Colors.white : const Color(0xFF2D3436),
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  subtitle,
                  style: TextStyle(
                    fontSize: 12,
                    fontWeight: FontWeight.w500,
                    color: isDark ? Colors.white60 : Colors.black54,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 8),
          Row(
            children: [
              _buildBadge(priority, priorityColor, priorityBgColor),
              const SizedBox(width: 6),
              _buildBadge(status, statusColor, statusBgColor),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBadge(String text, Color textColor, Color bgColor) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        text,
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.w800,
          color: textColor,
        ),
      ),
    );
  }
}
