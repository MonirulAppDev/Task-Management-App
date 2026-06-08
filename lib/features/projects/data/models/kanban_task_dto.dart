import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/kanban_task_entity.dart';
import 'kanban_tag_dto.dart';

part 'kanban_task_dto.freezed.dart';
part 'kanban_task_dto.g.dart';

@freezed
abstract class KanbanTaskDto with _$KanbanTaskDto {
  const factory KanbanTaskDto({
    required String id,
    required String title,
    required String subtitle,
    required List<KanbanTagDto> tags,
    required String priority,
    required String date,
    required String assigneeInitials,
    required String assigneeColor,
    required String status,
  }) = _KanbanTaskDto;

  const KanbanTaskDto._();

  factory KanbanTaskDto.fromJson(Map<String, dynamic> json) =>
      _$KanbanTaskDtoFromJson(json);

  factory KanbanTaskDto.fromEntity(KanbanTaskEntity entity) {
    return KanbanTaskDto(
      id: entity.id,
      title: entity.title,
      subtitle: entity.subtitle,
      tags: entity.tags.map((e) => KanbanTagDto.fromEntity(e)).toList(),
      priority: entity.priority,
      date: entity.date,
      assigneeInitials: entity.assigneeInitials,
      assigneeColor: entity.assigneeColor,
      status: entity.status,
    );
  }

  KanbanTaskEntity toEntity() {
    return KanbanTaskEntity(
      id: id,
      title: title,
      subtitle: subtitle,
      tags: tags.map((e) => e.toEntity()).toList(),
      priority: priority,
      date: date,
      assigneeInitials: assigneeInitials,
      assigneeColor: assigneeColor,
      status: status,
    );
  }
}
