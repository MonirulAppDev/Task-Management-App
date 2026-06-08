import 'package:flutter/material.dart';
import '../../../domain/models/kanban_task_model.dart';

class KanbanTagWidget extends StatelessWidget {
  final KanbanTag tag;

  const KanbanTagWidget({
    super.key,
    required this.tag,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
      decoration: BoxDecoration(
        color: tag.backgroundColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: tag.color.withValues(alpha: 0.2)),
      ),
      child: Text(
        tag.label,
        style: TextStyle(
          fontSize: 9,
          fontWeight: FontWeight.w900,
          color: tag.color,
        ),
      ),
    );
  }
}
