// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'work_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkStatsDto _$WorkStatsDtoFromJson(Map<String, dynamic> json) =>
    _WorkStatsDto(
      totalTasks: (json['totalTasks'] as num).toInt(),
      completedTasks: (json['completedTasks'] as num).toInt(),
      inProgressTasks: (json['inProgressTasks'] as num).toInt(),
      overdueTasks: (json['overdueTasks'] as num).toInt(),
    );

Map<String, dynamic> _$WorkStatsDtoToJson(_WorkStatsDto instance) =>
    <String, dynamic>{
      'totalTasks': instance.totalTasks,
      'completedTasks': instance.completedTasks,
      'inProgressTasks': instance.inProgressTasks,
      'overdueTasks': instance.overdueTasks,
    };
