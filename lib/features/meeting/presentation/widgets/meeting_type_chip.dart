import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';

class MeetingTypeChip extends StatelessWidget {
  final String type;

  const MeetingTypeChip({super.key, required this.type});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: isDark ? Colors.grey[800] : Colors.grey[100],
        borderRadius: BorderRadius.circular(6),
      ),
      child: Text(
        type.toUpperCase(),
        style: TextStyle(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          letterSpacing: 0.5,
          color: isDark ? Colors.white70 : Colors.grey[700],
        ),
      ),
    );
  }
}
