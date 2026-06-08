import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/user_entity.dart';

part 'user_dto.freezed.dart';
part 'user_dto.g.dart';

@freezed
abstract class UserDto with _$UserDto {
  const factory UserDto({
    int? id,
    String? email,
    @JsonKey(name: 'full_name') String? fullName,
    String? role,
  }) = _UserDto;

  const UserDto._();

  factory UserDto.fromJson(Map<String, dynamic> json) =>
      _$UserDtoFromJson(json);

  factory UserDto.fromEntity(UserEntity entity) => UserDto(
        id: entity.id,
        email: entity.email,
        fullName: entity.name,
        role: entity.role,
      );

  UserEntity toEntity() {
    return UserEntity(
      id: id ?? 0,
      email: email ?? '',
      name: fullName ?? '',
      role: role ?? 'user',
    );
  }
}
