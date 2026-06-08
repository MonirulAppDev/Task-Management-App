// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'team_avatar_dto.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_TeamAvatarDto _$TeamAvatarDtoFromJson(Map<String, dynamic> json) =>
    _TeamAvatarDto(
      initials: json['initials'] as String,
      color: json['color'] as String,
      textColor: json['textColor'] as String?,
    );

Map<String, dynamic> _$TeamAvatarDtoToJson(_TeamAvatarDto instance) =>
    <String, dynamic>{
      'initials': instance.initials,
      'color': instance.color,
      'textColor': instance.textColor,
    };
