// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanbanTaskDto _$KanbanTaskDtoFromJson(Map<String, dynamic> json) =>
    _KanbanTaskDto(
      id: json['id'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      tags: (json['tags'] as List<dynamic>)
          .map((e) => KanbanTagDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      priority: json['priority'] as String,
      date: json['date'] as String,
      assigneeInitials: json['assigneeInitials'] as String,
      assigneeColor: json['assigneeColor'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$KanbanTaskDtoToJson(_KanbanTaskDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'subtitle': instance.subtitle,
      'tags': instance.tags,
      'priority': instance.priority,
      'date': instance.date,
      'assigneeInitials': instance.assigneeInitials,
      'assigneeColor': instance.assigneeColor,
      'status': instance.status,
    };
