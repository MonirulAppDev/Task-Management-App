import 'package:flutter/material.dart';
import '../../../domain/models/kanban_task_model.dart';
import 'kanban_column.dart';

class ProjectBoardColumnBuilder extends StatelessWidget {
  final String status;
  final List<KanbanTaskModel> tasks;
  final void Function(KanbanTaskModel) onTaskDropped;
  final void Function(DragUpdateDetails) onDragUpdate;
  final VoidCallback? onDragEnd;

  const ProjectBoardColumnBuilder({
    super.key,
    required this.status,
    required this.tasks,
    required this.onTaskDropped,
    required this.onDragUpdate,
    required this.onDragEnd,
  });

  @override
  Widget build(BuildContext context) {
    final columnTasks = tasks.where((t) => t.status == status).toList();
    return KanbanColumn(
      title: status,
      count: columnTasks.length,
      tasks: columnTasks,
      onTaskDropped: onTaskDropped,
      onDragUpdate: onDragUpdate,
      onDragEnd: onDragEnd,
    );
  }
}
