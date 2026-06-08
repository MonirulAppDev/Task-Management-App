// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'completed_task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CompletedTaskDto _$CompletedTaskDtoFromJson(Map<String, dynamic> json) =>
    _CompletedTaskDto(
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
      date: json['date'] as String,
    );

Map<String, dynamic> _$CompletedTaskDtoToJson(_CompletedTaskDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'subtitle': instance.subtitle,
      'date': instance.date,
    };
