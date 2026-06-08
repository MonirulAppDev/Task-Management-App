import 'team_avatar_entity.dart';
import 'project_phase_entity.dart';
import 'project_stats_entity.dart';
import 'kanban_task_entity.dart';

export 'team_avatar_entity.dart';
export 'project_phase_entity.dart';
export 'project_stats_entity.dart';
export 'kanban_task_entity.dart';
export 'kanban_tag_entity.dart';

class ProjectDetailsEntity {
  final String id;
  final String title;
  final String description;
  final List<TeamAvatarEntity> teamAvatars;
  final ProjectPhaseEntity phase;
  final List<String> tags;
  final ProjectStatsEntity stats;
  final List<KanbanTaskEntity> tasks;

  const ProjectDetailsEntity({
    required this.id,
    required this.title,
    required this.description,
    required this.teamAvatars,
    required this.phase,
    required this.tags,
    required this.stats,
    required this.tasks,
  });

  ProjectDetailsEntity copyWith({
    String? id,
    String? title,
    String? description,
    List<TeamAvatarEntity>? teamAvatars,
    ProjectPhaseEntity? phase,
    List<String>? tags,
    ProjectStatsEntity? stats,
    List<KanbanTaskEntity>? tasks,
  }) {
    return ProjectDetailsEntity(
      id: id ?? this.id,
      title: title ?? this.title,
      description: description ?? this.description,
      teamAvatars: teamAvatars ?? this.teamAvatars,
      phase: phase ?? this.phase,
      tags: tags ?? this.tags,
      stats: stats ?? this.stats,
      tasks: tasks ?? this.tasks,
    );
  }
}
