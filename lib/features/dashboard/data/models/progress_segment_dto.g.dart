// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'progress_segment_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProgressSegmentDto _$ProgressSegmentDtoFromJson(Map<String, dynamic> json) =>
    _ProgressSegmentDto(
      percentage: (json['percentage'] as num).toDouble(),
      colorHex: json['colorHex'] as String,
    );

Map<String, dynamic> _$ProgressSegmentDtoToJson(_ProgressSegmentDto instance) =>
    <String, dynamic>{
      'percentage': instance.percentage,
      'colorHex': instance.colorHex,
    };
