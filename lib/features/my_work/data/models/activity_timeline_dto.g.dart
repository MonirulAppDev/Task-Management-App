// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'activity_timeline_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ActivityTimelineDto _$ActivityTimelineDtoFromJson(Map<String, dynamic> json) =>
    _ActivityTimelineDto(
      icon: json['icon'] as String,
      iconColor: json['iconColor'] as String,
      iconBgColor: json['iconBgColor'] as String,
      title: json['title'] as String,
      subtitle: json['subtitle'] as String,
    );

Map<String, dynamic> _$ActivityTimelineDtoToJson(
  _ActivityTimelineDto instance,
) => <String, dynamic>{
  'icon': instance.icon,
  'iconColor': instance.iconColor,
  'iconBgColor': instance.iconBgColor,
  'title': instance.title,
  'subtitle': instance.subtitle,
};
