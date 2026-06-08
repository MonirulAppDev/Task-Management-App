// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskDto _$TaskDtoFromJson(Map<String, dynamic> json) => _TaskDto(
  title: json['title'] as String,
  subtitle: json['subtitle'] as String,
  tags:
      (json['tags'] as List<dynamic>?)?.map((e) => e as String).toList() ??
      const [],
  status: json['status'] as String,
  statusColorHex: json['statusColorHex'] as String,
);

Map<String, dynamic> _$TaskDtoToJson(_TaskDto instance) => <String, dynamic>{
  'title': instance.title,
  'subtitle': instance.subtitle,
  'tags': instance.tags,
  'status': instance.status,
  'statusColorHex': instance.statusColorHex,
};
