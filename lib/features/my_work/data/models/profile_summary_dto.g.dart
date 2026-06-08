// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'profile_summary_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProfileSummaryDto _$ProfileSummaryDtoFromJson(Map<String, dynamic> json) =>
    _ProfileSummaryDto(
      name: json['name'] as String,
      role: json['role'] as String,
      email: json['email'] as String,
      completionPercentage: (json['completionPercentage'] as num).toDouble(),
    );

Map<String, dynamic> _$ProfileSummaryDtoToJson(_ProfileSummaryDto instance) =>
    <String, dynamic>{
      'name': instance.name,
      'role': instance.role,
      'email': instance.email,
      'completionPercentage': instance.completionPercentage,
    };
