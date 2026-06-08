// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'discipline_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DisciplineDto _$DisciplineDtoFromJson(Map<String, dynamic> json) =>
    _DisciplineDto(
      name: json['name'] as String,
      count: (json['count'] as num).toInt(),
      colorHex: json['colorHex'] as String,
    );

Map<String, dynamic> _$DisciplineDtoToJson(_DisciplineDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'count': instance.count,
      'colorHex': instance.colorHex,
    };
