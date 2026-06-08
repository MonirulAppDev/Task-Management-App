// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectDto _$ProjectDtoFromJson(Map<String, dynamic> json) => _ProjectDto(
  title: json['title'] as String,
  initials: json['initials'] as String,
  status: json['status'] as String,
  totalTasks: (json['totalTasks'] as num).toInt(),
  percentage: (json['percentage'] as num).toInt(),
  backlog: (json['backlog'] as num).toInt(),
  inProgress: (json['inProgress'] as num).toInt(),
  review: (json['review'] as num).toInt(),
  done: (json['done'] as num).toInt(),
  progressSegments:
      (json['progressSegments'] as List<dynamic>?)
          ?.map((e) => ProgressSegmentDto.fromJson(e as Map<String, dynamic>))
          .toList() ??
      const [],
);

Map<String, dynamic> _$ProjectDtoToJson(_ProjectDto instance) =>
    <String, dynamic>{
      'title': instance.title,
      'initials': instance.initials,
      'status': instance.status,
      'totalTasks': instance.totalTasks,
      'percentage': instance.percentage,
      'backlog': instance.backlog,
      'inProgress': instance.inProgress,
      'review': instance.review,
      'done': instance.done,
      'progressSegments': instance.progressSegments,
    };
