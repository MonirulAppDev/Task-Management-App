import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class DisciplineTagsSection extends StatelessWidget {
  final List<String> tags;

  const DisciplineTagsSection({super.key, required this.tags});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              'DISCIPLINE TAGS',
              style: TextStyle(
                fontSize: 10,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
                color: isDark ? Colors.white54 : Colors.grey[600],
              ),
            ),
            const Icon(Icons.add, size: 18, color: Color(0xFF0A5C43)),
          ],
        ),
        const SizedBox(height: 12),
        Wrap(
          spacing: 8,
          runSpacing: 8,
          children: tags.map((tag) => _buildTagChip(tag, isDark)).toList(),
        ),
      ],
    );
  }

  Widget _buildTagChip(String label, bool isDark) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.1) : Colors.grey[100],
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            label,
            style: TextStyle(
              fontSize: 11,
              color: isDark ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(width: 4),
          Icon(
            Icons.close,
            size: 12,
            color: isDark ? Colors.white54 : Colors.black45,
          ),
        ],
      ),
    );
  }
}
