// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_stats_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectStatsDto _$ProjectStatsDtoFromJson(Map<String, dynamic> json) =>
    _ProjectStatsDto(
      budgetUsed: (json['budgetUsed'] as num).toDouble(),
      budgetTotal: (json['budgetTotal'] as num).toDouble(),
      budgetCurrency: json['budgetCurrency'] as String,
      progressPercentage: (json['progressPercentage'] as num).toInt(),
      tasksCompleted: (json['tasksCompleted'] as num).toInt(),
      tasksTotal: (json['tasksTotal'] as num).toInt(),
    );

Map<String, dynamic> _$ProjectStatsDtoToJson(_ProjectStatsDto instance) =>
    <String, dynamic>{
      'budgetUsed': instance.budgetUsed,
      'budgetTotal': instance.budgetTotal,
      'budgetCurrency': instance.budgetCurrency,
      'progressPercentage': instance.progressPercentage,
      'tasksCompleted': instance.tasksCompleted,
      'tasksTotal': instance.tasksTotal,
    };
