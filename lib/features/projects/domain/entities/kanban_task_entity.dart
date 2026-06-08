import 'kanban_tag_entity.dart';

class KanbanTaskEntity {
  final String id;
  final String title;
  final String subtitle;
  final List<KanbanTagEntity> tags;
  final String priority;
  final String date;
  final String assigneeInitials;
  final String assigneeColor;
  final String status;

  const KanbanTaskEntity({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tags,
    required this.priority,
    required this.date,
    required this.assigneeInitials,
    required this.assigneeColor,
    required this.status,
  });

  KanbanTaskEntity copyWith({
    String? id,
    String? title,
    String? subtitle,
    List<KanbanTagEntity>? tags,
    String? priority,
    String? date,
    String? assigneeInitials,
    String? assigneeColor,
    String? status,
  }) {
    return KanbanTaskEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      tags: tags ?? this.tags,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      assigneeInitials: assigneeInitials ?? this.assigneeInitials,
      assigneeColor: assigneeColor ?? this.assigneeColor,
      status: status ?? this.status,
    );
  }
}
