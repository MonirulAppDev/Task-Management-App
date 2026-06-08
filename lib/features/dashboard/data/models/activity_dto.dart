import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/activity_entity.dart';

part 'activity_dto.freezed.dart';
part 'activity_dto.g.dart';

@freezed
abstract class ActivityDto with _$ActivityDto {
  const factory ActivityDto({
    required String initials,
    required String action,
    required String time,
  }) = _ActivityDto;

  const ActivityDto._();

  factory ActivityDto.fromJson(Map<String, dynamic> json) =>
      _$ActivityDtoFromJson(json);

  factory ActivityDto.fromEntity(ActivityEntity entity) => ActivityDto(
        initials: entity.initials,
        action: entity.action,
        time: entity.time,
      );

  ActivityEntity toEntity() => ActivityEntity(
        initials: initials,
        action: action,
        time: time,
      );
}
