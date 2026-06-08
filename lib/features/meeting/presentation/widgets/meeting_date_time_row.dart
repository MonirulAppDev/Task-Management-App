import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';

class MeetingDateTimeRow extends StatelessWidget {
  final String date;
  final String time;

  const MeetingDateTimeRow({
    super.key,
    required this.date,
    required this.time,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Row(
      children: [
        Icon(
          Icons.calendar_today_outlined,
          size: 16,
          color: isDark ? Colors.white54 : Colors.grey[500],
        ),
        const SizedBox(width: 6),
        Text(
          date,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white70 : Colors.grey[700],
          ),
        ),
        const SizedBox(width: 16),
        Icon(
          Icons.access_time,
          size: 16,
          color: isDark ? Colors.white54 : Colors.grey[500],
        ),
        const SizedBox(width: 6),
        Text(
          time,
          style: TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: isDark ? Colors.white70 : Colors.grey[700],
          ),
        ),
      ],
    );
  }
}
