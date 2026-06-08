import 'package:flutter/material.dart';
import 'project_member_item.dart';
import '../../../../../core/extensions/context_extensions.dart';

class ProjectMembersList extends StatelessWidget {
  const ProjectMembersList({super.key});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    // List of members based on the mock data
    final members = [
      {'initials': 'KH', 'color': const Color(0xFFF97316)},
      {'initials': 'AH', 'color': const Color(0xFF059669)},
      {'initials': 'RA', 'color': const Color(0xFFA855F7)},
      {'initials': 'CA', 'color': const Color(0xFFEC4899)}, // Pink for CA
      {'initials': 'FK', 'color': const Color(0xFFEF4444)}, // Red for FK
    ];

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(24),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.05)
            : const Color(0xFFF0FDF4),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Team Members',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: isDark ? Colors.white : const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 16),
          ...members.map(
            (member) => ProjectMemberItem(
              initials: member['initials'] as String,
              color: member['color'] as Color,
            ),
          ),
        ],
      ),
    );
  }
}
