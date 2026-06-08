import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/login_entity.dart';

part 'login_dto.freezed.dart';
part 'login_dto.g.dart';

@freezed
abstract class LoginDto with _$LoginDto {
  const factory LoginDto({
    required String username,
    required String password,
  }) = _LoginDto;

  const LoginDto._();

  factory LoginDto.fromJson(Map<String, dynamic> json) =>
      _$LoginDtoFromJson(json);

  factory LoginDto.fromEntity(LoginEntity entity) => LoginDto(
        username: entity.username,
        password: entity.password,
      );

  LoginEntity toEntity() => LoginEntity(
        username: username,
        password: password,
      );
}
