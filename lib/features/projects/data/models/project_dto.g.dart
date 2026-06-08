// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectDto _$ProjectDtoFromJson(Map<String, dynamic> json) => _ProjectDto(
  id: json['id'] as String,
  initial: json['initial'] as String,
  title: json['title'] as String,
  progress: (json['progress'] as num).toDouble(),
  status: json['status'] as String,
  taskCount: (json['taskCount'] as num).toInt(),
);

Map<String, dynamic> _$ProjectDtoToJson(_ProjectDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'initial': instance.initial,
      'title': instance.title,
      'progress': instance.progress,
      'status': instance.status,
      'taskCount': instance.taskCount,
    };
