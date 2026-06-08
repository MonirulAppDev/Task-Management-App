import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../../../../dashboard/presentation/widgets/common/build_glass_section.dart';
import '../../../domain/models/kanban_task_model.dart';
import 'kanban_task_card.dart';

class KanbanColumn extends StatelessWidget {
  final String title;
  final int count;
  final List<KanbanTaskModel> tasks;
  final void Function(KanbanTaskModel) onTaskDropped;
  final void Function(DragUpdateDetails)? onDragUpdate;
  final VoidCallback? onDragEnd;

  const KanbanColumn({
    super.key,
    required this.title,
    required this.count,
    required this.tasks,
    required this.onTaskDropped,
    this.onDragUpdate,
    this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return DragTarget<KanbanTaskModel>(
      onWillAcceptWithDetails: (details) {
        // Prevent dropping onto the same column if already there (optional, but good practice)
        return details.data.status != title;
      },
      onAcceptWithDetails: (details) {
        onTaskDropped(details.data);
      },
      builder: (context, candidateData, rejectedData) {
        final isHovering = candidateData.isNotEmpty;

        return Container(
          width: 320, // Fixed width for columns
          margin: const EdgeInsets.only(right: 24),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(24),
            border: isHovering 
                ? Border.all(color: const Color(0xFF10B981).withValues(alpha: 0.5), width: 2)
                : Border.all(color: Colors.transparent, width: 2),
          ),
          child: BuildGlassSection(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      title.toUpperCase(),
                      style: TextStyle(
                        fontSize: 12,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 1.2,
                        color: isDark ? Colors.white : const Color(0xFF2D3436),
                      ),
                    ),
                    const SizedBox(width: 8),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white12 : Colors.grey[200],
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: Text(
                        count.toString(),
                        style: TextStyle(
                          fontSize: 10,
                          fontWeight: FontWeight.bold,
                          color: isDark ? Colors.white70 : Colors.black54,
                        ),
                      ),
                    ),
                    const Spacer(),
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        color: isDark ? Colors.white12 : Colors.white,
                        borderRadius: BorderRadius.circular(8),
                        boxShadow: isDark
                            ? []
                            : [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.05),
                                  blurRadius: 4,
                                  offset: const Offset(0, 2),
                                )
                              ],
                      ),
                      child: Icon(
                        Icons.add,
                        size: 16,
                        color: isDark ? Colors.white70 : Colors.black45,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 20),
                ...tasks.map((task) => KanbanTaskCard(
                      task: task,
                      onDragUpdate: onDragUpdate,
                      onDragEnd: onDragEnd,
                    )),
                if (tasks.isEmpty)
                  Container(
                    height: 100,
                    alignment: Alignment.center,
                    child: Text(
                      'No tasks',
                      style: TextStyle(
                        color: isDark ? Colors.white30 : Colors.black26,
                      ),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
