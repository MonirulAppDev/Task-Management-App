// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'deadline_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DeadlineDto _$DeadlineDtoFromJson(Map<String, dynamic> json) => _DeadlineDto(
  daysOverdue: (json['daysOverdue'] as num).toInt(),
  taskName: json['taskName'] as String,
  projectName: json['projectName'] as String,
);

Map<String, dynamic> _$DeadlineDtoToJson(_DeadlineDto instance) =>
    <String, dynamic>{
      'daysOverdue': instance.daysOverdue,
      'taskName': instance.taskName,
      'projectName': instance.projectName,
    };
