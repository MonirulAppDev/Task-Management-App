import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/activity_timeline_entity.dart';

part 'activity_timeline_dto.freezed.dart';
part 'activity_timeline_dto.g.dart';

@freezed
abstract class ActivityTimelineDto with _$ActivityTimelineDto {
  const factory ActivityTimelineDto({
    required String icon,
    required String iconColor,
    required String iconBgColor,
    required String title,
    required String subtitle,
  }) = _ActivityTimelineDto;

  const ActivityTimelineDto._();

  factory ActivityTimelineDto.fromJson(Map<String, dynamic> json) =>
      _$ActivityTimelineDtoFromJson(json);

  ActivityTimelineEntity toEntity() {
    return ActivityTimelineEntity(
      icon: icon,
      iconColor: iconColor,
      iconBgColor: iconBgColor,
      title: title,
      subtitle: subtitle,
    );
  }

  factory ActivityTimelineDto.fromEntity(ActivityTimelineEntity entity) {
    return ActivityTimelineDto(
      icon: entity.icon,
      iconColor: entity.iconColor,
      iconBgColor: entity.iconBgColor,
      title: entity.title,
      subtitle: entity.subtitle,
    );
  }
}
