// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_details_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectDetailsDto _$ProjectDetailsDtoFromJson(Map<String, dynamic> json) =>
    _ProjectDetailsDto(
      id: json['id'] as String,
      title: json['title'] as String,
      description: json['description'] as String,
      teamAvatars: (json['teamAvatars'] as List<dynamic>)
          .map((e) => TeamAvatarDto.fromJson(e as Map<String, dynamic>))
          .toList(),
      phase: ProjectPhaseDto.fromJson(json['phase'] as Map<String, dynamic>),
      tags: (json['tags'] as List<dynamic>).map((e) => e as String).toList(),
      stats: ProjectStatsDto.fromJson(json['stats'] as Map<String, dynamic>),
      tasks: (json['tasks'] as List<dynamic>)
          .map((e) => KanbanTaskDto.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$ProjectDetailsDtoToJson(_ProjectDetailsDto instance) =>
    <String, dynamic>{
      'id': instance.id,
      'title': instance.title,
      'description': instance.description,
      'teamAvatars': instance.teamAvatars,
      'phase': instance.phase,
      'tags': instance.tags,
      'stats': instance.stats,
      'tasks': instance.tasks,
    };
