import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class ProjectTabItem extends StatelessWidget {
  final String title;
  final IconData icon;
  final bool isSelected;

  const ProjectTabItem({
    super.key,
    required this.title,
    required this.icon,
    required this.isSelected,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: isSelected
            ? (isDark ? Colors.grey[800] : Colors.white)
            : Colors.transparent,
        borderRadius: BorderRadius.circular(12),
        boxShadow: isSelected && !isDark
            ? [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.05),
                  blurRadius: 10,
                  offset: const Offset(0, 2),
                ),
              ]
            : null,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            size: 16,
            color: isSelected
                ? (isDark ? Colors.white : const Color(0xFF2D3436))
                : (isDark ? Colors.white60 : Colors.black54),
          ),
          const SizedBox(width: 8),
          Text(
            title,
            style: context.textTheme.labelMedium?.copyWith(
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w600,
              color: isSelected
                  ? (isDark ? Colors.white : const Color(0xFF2D3436))
                  : (isDark ? Colors.white60 : Colors.black54),
            ),
          ),
        ],
      ),
    );
  }
}
