import 'package:flutter/material.dart';
import 'project_tab_item.dart';
import '../../../../../core/extensions/context_extensions.dart';

class ProjectTabs extends StatelessWidget {
  final int selectedIndex;
  final ValueChanged<int> onChanged;

  const ProjectTabs({
    super.key,
    required this.selectedIndex,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 4),
      decoration: BoxDecoration(
        color: isDark
            ? Colors.white.withValues(alpha: 0.1)
            : Colors.white.withValues(alpha: 0.5),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: isDark
              ? Colors.white.withValues(alpha: 0.05)
              : Colors.white.withValues(alpha: 0.5),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(0),
              child: ProjectTabItem(
                title: 'Board',
                icon: Icons.grid_view_rounded,
                isSelected: selectedIndex == 0,
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(1),
              child: ProjectTabItem(
                title: 'Dashboard',
                icon: Icons.dashboard_outlined,
                isSelected: selectedIndex == 1,
              ),
            ),
          ),
          Expanded(
            child: GestureDetector(
              onTap: () => onChanged(2),
              child: ProjectTabItem(
                title: 'Members',
                icon: Icons.people_outline,
                isSelected: selectedIndex == 2,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
