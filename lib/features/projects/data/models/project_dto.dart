import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/project_entity.dart';

part 'project_dto.freezed.dart';
part 'project_dto.g.dart';

@freezed
abstract class ProjectDto with _$ProjectDto {
  const factory ProjectDto({
    required String id,
    required String initial,
    required String title,
    required double progress,
    required String status,
    required int taskCount,
  }) = _ProjectDto;

  const ProjectDto._();

  factory ProjectDto.fromJson(Map<String, dynamic> json) =>
      _$ProjectDtoFromJson(json);

  ProjectEntity toEntity() {
    return ProjectEntity(
      id: id,
      initial: initial,
      title: title,
      progress: progress,
      status: status,
      taskCount: taskCount,
    );
  }

  factory ProjectDto.fromEntity(ProjectEntity entity) {
    return ProjectDto(
      id: entity.id,
      initial: entity.initial,
      title: entity.title,
      progress: entity.progress,
      status: entity.status,
      taskCount: entity.taskCount,
    );
  }
}
