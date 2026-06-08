// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'project_phase_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProjectPhaseDto _$ProjectPhaseDtoFromJson(Map<String, dynamic> json) =>
    _ProjectPhaseDto(
      name: json['name'] as String,
      percentage: (json['percentage'] as num).toInt(),
    );

Map<String, dynamic> _$ProjectPhaseDtoToJson(_ProjectPhaseDto instance) =>
    <String, dynamic>{'name': instance.name, 'percentage': instance.percentage};
