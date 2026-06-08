import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';

class MeetingStatusChip extends StatelessWidget {
  final String status;

  const MeetingStatusChip({super.key, required this.status});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    Color bgColor;
    Color textColor;

    switch (status.toLowerCase()) {
      case 'scheduled':
        bgColor = const Color(0xFFE3F2FD);
        textColor = const Color(0xFF1976D2);
        break;
      case 'pending':
        bgColor = const Color(0xFFFFF3E0);
        textColor = const Color(0xFFF57C00);
        break;
      case 'confirmed':
        bgColor = const Color(0xFFE8F5E9);
        textColor = const Color(0xFF388E3C);
        break;
      case 'mandatory':
        bgColor = const Color(0xFF0A3622);
        textColor = Colors.white;
        break;
      case 'draft':
      default:
        bgColor = isDark ? Colors.grey[800]! : Colors.grey[200]!;
        textColor = isDark ? Colors.white70 : Colors.grey[700]!;
    }

    if (isDark && status.toLowerCase() != 'mandatory') {
      bgColor = bgColor.withValues(alpha: 0.15);
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        status,
        style: TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}
