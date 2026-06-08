// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'current_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CurrentTaskDto _$CurrentTaskDtoFromJson(Map<String, dynamic> json) =>
    _CurrentTaskDto(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      priority: json['priority'] as String,
      status: json['status'] as String,
    );

Map<String, dynamic> _$CurrentTaskDtoToJson(_CurrentTaskDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'priority': instance.priority,
      'status': instance.status,
    };
