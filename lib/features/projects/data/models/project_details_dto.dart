import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/project_details_entity.dart';
import 'team_avatar_dto.dart';
import 'project_phase_dto.dart';
import 'project_stats_dto.dart';
import 'kanban_task_dto.dart';
import 'kanban_tag_dto.dart';

export 'team_avatar_dto.dart';
export 'project_phase_dto.dart';
export 'project_stats_dto.dart';
export 'kanban_task_dto.dart';
export 'kanban_tag_dto.dart';

part 'project_details_dto.freezed.dart';
part 'project_details_dto.g.dart';

@freezed
abstract class ProjectDetailsDto with _$ProjectDetailsDto {
  const factory ProjectDetailsDto({
    required String id,
    required String title,
    required String description,
    required List<TeamAvatarDto> teamAvatars,
    required ProjectPhaseDto phase,
    required List<String> tags,
    required ProjectStatsDto stats,
    required List<KanbanTaskDto> tasks,
  }) = _ProjectDetailsDto;

  const ProjectDetailsDto._();

  factory ProjectDetailsDto.fromJson(Map<String, dynamic> json) =>
      _$ProjectDetailsDtoFromJson(json);

  factory ProjectDetailsDto.fromEntity(ProjectDetailsEntity entity) {
    return ProjectDetailsDto(
      id: entity.id,
      title: entity.title,
      description: entity.description,
      teamAvatars: entity.teamAvatars.map((e) => TeamAvatarDto.fromEntity(e)).toList(),
      phase: ProjectPhaseDto.fromEntity(entity.phase),
      tags: entity.tags,
      stats: ProjectStatsDto.fromEntity(entity.stats),
      tasks: entity.tasks.map((e) => KanbanTaskDto.fromEntity(e)).toList(),
    );
  }

  ProjectDetailsEntity toEntity() {
    return ProjectDetailsEntity(
      id: id,
      title: title,
      description: description,
      teamAvatars: teamAvatars.map((e) => e.toEntity()).toList(),
      phase: phase.toEntity(),
      tags: tags,
      stats: stats.toEntity(),
      tasks: tasks.map((e) => e.toEntity()).toList(),
    );
  }
}
