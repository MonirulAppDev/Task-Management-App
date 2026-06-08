import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/team_avatar_entity.dart';

part 'team_avatar_dto.freezed.dart';
part 'team_avatar_dto.g.dart';

@freezed
abstract class TeamAvatarDto with _$TeamAvatarDto {
  const factory TeamAvatarDto({
    required String initials,
    required String color,
    String? textColor,
  }) = _TeamAvatarDto;

  const TeamAvatarDto._();

  factory TeamAvatarDto.fromJson(Map<String, dynamic> json) =>
      _$TeamAvatarDtoFromJson(json);

  factory TeamAvatarDto.fromEntity(TeamAvatarEntity entity) {
    return TeamAvatarDto(
      initials: entity.initials,
      color: entity.color,
      textColor: entity.textColor,
    );
  }

  TeamAvatarEntity toEntity() {
    return TeamAvatarEntity(
      initials: initials,
      color: color,
      textColor: textColor,
    );
  }
}
