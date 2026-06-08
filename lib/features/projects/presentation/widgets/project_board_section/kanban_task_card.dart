import 'package:flutter/material.dart';
import 'kanban_task_card_content.dart';
import '../../../domain/models/kanban_task_model.dart';

class KanbanTaskCard extends StatelessWidget {
  final KanbanTaskModel task;
  final void Function(DragUpdateDetails)? onDragUpdate;
  final VoidCallback? onDragEnd;

  const KanbanTaskCard({
    super.key,
    required this.task,
    this.onDragUpdate,
    this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    return LongPressDraggable<KanbanTaskModel>(
      data: task,
      dragAnchorStrategy: pointerDragAnchorStrategy,
      onDragUpdate: onDragUpdate,
      onDragEnd: (_) => onDragEnd?.call(),
      onDraggableCanceled: (_, __) => onDragEnd?.call(),
      feedback: Material(
        color: Colors.transparent,
        child: SizedBox(
          width: 300, // Fixed width for the dragged item to match column width
          child: Opacity(
            opacity: 0.9,
            child: KanbanTaskCardContent(task: task, isDragging: true),
          ),
        ),
      ),
      childWhenDragging: Opacity(
        opacity: 0.3,
        child: KanbanTaskCardContent(task: task),
      ),
      child: KanbanTaskCardContent(task: task),
    );
  }


}
