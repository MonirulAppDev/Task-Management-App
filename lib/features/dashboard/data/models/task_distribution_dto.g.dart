// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'task_distribution_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TaskDistributionDto _$TaskDistributionDtoFromJson(Map<String, dynamic> json) =>
    _TaskDistributionDto(
      completed: (json['completed'] as num).toInt(),
      inProgress: (json['inProgress'] as num).toInt(),
      inReview: (json['inReview'] as num).toInt(),
      backlog: (json['backlog'] as num).toInt(),
    );

Map<String, dynamic> _$TaskDistributionDtoToJson(
  _TaskDistributionDto instance,
) => <String, dynamic>{
  'completed': instance.completed,
  'inProgress': instance.inProgress,
  'inReview': instance.inReview,
  'backlog': instance.backlog,
};
