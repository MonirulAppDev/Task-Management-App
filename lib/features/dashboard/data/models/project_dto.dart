import 'package:freezed_annotation/freezed_annotation.dart';

import '../../domain/entities/project_entity.dart';
import 'progress_segment_dto.dart';

part 'project_dto.freezed.dart';
part 'project_dto.g.dart';

@freezed
abstract class ProjectDto with _$ProjectDto {
  const factory ProjectDto({
    required String title,
    required String initials,
    required String status,
    required int totalTasks,
    required int percentage,
    required int backlog,
    required int inProgress,
    required int review,
    required int done,
    @Default([]) List<ProgressSegmentDto> progressSegments,
  }) = _ProjectDto;

  const ProjectDto._();

  factory ProjectDto.fromJson(Map<String, dynamic> json) =>
      _$ProjectDtoFromJson(json);

  factory ProjectDto.fromEntity(ProjectEntity entity) => ProjectDto(
    title: entity.title,
    initials: entity.initials,
    status: entity.status,
    totalTasks: entity.totalTasks,
    percentage: entity.percentage,
    backlog: entity.backlog,
    inProgress: entity.inProgress,
    review: entity.review,
    done: entity.done,
    progressSegments: entity.progressSegments
        .map((e) => ProgressSegmentDto.fromEntity(e))
        .toList(),
  );

  ProjectEntity toEntity() => ProjectEntity(
    title: title,
    initials: initials,
    status: status,
    totalTasks: totalTasks,
    percentage: percentage,
    backlog: backlog,
    inProgress: inProgress,
    review: review,
    done: done,
    progressSegments: progressSegments.map((e) => e.toEntity()).toList(),
  );
}
