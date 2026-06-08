import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/profile_summary_entity.dart';

part 'profile_summary_dto.freezed.dart';
part 'profile_summary_dto.g.dart';

@freezed
abstract class ProfileSummaryDto with _$ProfileSummaryDto {
  const factory ProfileSummaryDto({
    required String name,
    required String role,
    required String email,
    required double completionPercentage,
  }) = _ProfileSummaryDto;

  const ProfileSummaryDto._();

  factory ProfileSummaryDto.fromJson(Map<String, dynamic> json) =>
      _$ProfileSummaryDtoFromJson(json);

  ProfileSummaryEntity toEntity() {
    return ProfileSummaryEntity(
      name: name,
      role: role,
      email: email,
      completionPercentage: completionPercentage,
    );
  }

  factory ProfileSummaryDto.fromEntity(ProfileSummaryEntity entity) {
    return ProfileSummaryDto(
      name: entity.name,
      role: entity.role,
      email: entity.email,
      completionPercentage: entity.completionPercentage,
    );
  }
}
