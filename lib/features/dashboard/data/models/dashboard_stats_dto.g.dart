// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardStatsDto _$DashboardStatsDtoFromJson(Map<String, dynamic> json) =>
    _DashboardStatsDto(
      completionPercentage: (json['completionPercentage'] as num).toInt(),
      myTasks: DashboardStatItemDto.fromJson(
        json['myTasks'] as Map<String, dynamic>,
      ),
      inProgress: DashboardStatItemDto.fromJson(
        json['inProgress'] as Map<String, dynamic>,
      ),
      completed: DashboardStatItemDto.fromJson(
        json['completed'] as Map<String, dynamic>,
      ),
      overdue: DashboardStatItemDto.fromJson(
        json['overdue'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$DashboardStatsDtoToJson(_DashboardStatsDto instance) =>
    <String, dynamic>{
      'completionPercentage': instance.completionPercentage,
      'myTasks': instance.myTasks,
      'inProgress': instance.inProgress,
      'completed': instance.completed,
      'overdue': instance.overdue,
    };
