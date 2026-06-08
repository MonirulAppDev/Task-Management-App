import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/project_phase_entity.dart';

part 'project_phase_dto.freezed.dart';
part 'project_phase_dto.g.dart';

@freezed
abstract class ProjectPhaseDto with _$ProjectPhaseDto {
  const factory ProjectPhaseDto({
    required String name,
    required int percentage,
  }) = _ProjectPhaseDto;

  const ProjectPhaseDto._();

  factory ProjectPhaseDto.fromJson(Map<String, dynamic> json) =>
      _$ProjectPhaseDtoFromJson(json);

  factory ProjectPhaseDto.fromEntity(ProjectPhaseEntity entity) {
    return ProjectPhaseDto(
      name: entity.name,
      percentage: entity.percentage,
    );
  }

  ProjectPhaseEntity toEntity() {
    return ProjectPhaseEntity(
      name: name,
      percentage: percentage,
    );
  }
}
