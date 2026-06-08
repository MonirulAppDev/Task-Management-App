import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../domain/models/kanban_task_model.dart';
import '../../providers/projects_notifier.dart';
import 'edit_task_dialog.dart';
import 'kanban_tag_widget.dart';

class KanbanTaskCardContent extends ConsumerWidget {
  final KanbanTaskModel task;
  final bool isDragging;

  const KanbanTaskCardContent({
    super.key,
    required this.task,
    this.isDragging = false,
  });

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;

    return GestureDetector(
      onTap: () async {
        if (!isDragging) {
          final updatedTask = await showDialog<KanbanTaskModel>(
            context: context,
            builder: (context) => EditTaskDialog(task: task),
          );

          if (updatedTask != null && updatedTask != task) {
            // Update the state and JSON
            ref
                .read(projectsProvider.notifier)
                .updateTask(updatedTask.toEntity());
          }
        }
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: 12),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isDark ? const Color(0xFF1E2124) : Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: isDark
              ? []
              : [
                  BoxShadow(
                    color: Colors.black.withValues(
                      alpha: isDragging ? 0.1 : 0.03,
                    ),
                    blurRadius: isDragging ? 20 : 10,
                    offset: isDragging
                        ? const Offset(0, 10)
                        : const Offset(0, 4),
                  ),
                ],
          border: Border.all(
            color: isDark
                ? Colors.white.withValues(alpha: 0.05)
                : Colors.transparent,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: Text(
                    task.title,
                    style: context.textTheme.titleSmall?.copyWith(
                      fontWeight: FontWeight.bold,
                      color: isDark ? Colors.white : const Color(0xFF2D3436),
                    ),
                  ),
                ),
                Icon(
                  Icons.drag_indicator,
                  size: 16,
                  color: isDark ? Colors.white30 : Colors.black26,
                ),
              ],
            ),
            const SizedBox(height: 8),
            Text(
              task.subtitle,
              style: context.textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white60 : Colors.black54,
                height: 1.4,
              ),
            ),
            const SizedBox(height: 12),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: task.tags
                  .map((tag) => KanbanTagWidget(tag: tag))
                  .toList(),
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 8,
                    vertical: 4,
                  ),
                  decoration: BoxDecoration(
                    color: task.priority.color.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(6),
                  ),
                  child: Text(
                    task.priority.label,
                    style: TextStyle(
                      fontSize: 9,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 0.5,
                      color: task.priority.color,
                    ),
                  ),
                ),
                const SizedBox(width: 12),
                Text(
                  task.date,
                  style: TextStyle(
                    fontSize: 10,
                    fontWeight: FontWeight.w800,
                    color: isDark ? Colors.white30 : Colors.black38,
                  ),
                ),
                const Spacer(),
                CircleAvatar(
                  radius: 12,
                  backgroundColor: task.assigneeColor,
                  child: Text(
                    task.assigneeInitials,
                    style: const TextStyle(
                      fontSize: 10,
                      fontWeight: FontWeight.bold,
                      color: Colors.white,
                    ),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
