// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'kanban_tag_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_KanbanTagDto _$KanbanTagDtoFromJson(Map<String, dynamic> json) =>
    _KanbanTagDto(
      label: json['label'] as String,
      color: json['color'] as String,
      backgroundColor: json['backgroundColor'] as String,
    );

Map<String, dynamic> _$KanbanTagDtoToJson(_KanbanTagDto instance) =>
    <String, dynamic>{
      'label': instance.label,
      'color': instance.color,
      'backgroundColor': instance.backgroundColor,
    };
