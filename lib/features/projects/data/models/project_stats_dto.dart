import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/project_stats_entity.dart';

part 'project_stats_dto.freezed.dart';
part 'project_stats_dto.g.dart';

@freezed
abstract class ProjectStatsDto with _$ProjectStatsDto {
  const factory ProjectStatsDto({
    required double budgetUsed,
    required double budgetTotal,
    required String budgetCurrency,
    required int progressPercentage,
    required int tasksCompleted,
    required int tasksTotal,
  }) = _ProjectStatsDto;

  const ProjectStatsDto._();

  factory ProjectStatsDto.fromJson(Map<String, dynamic> json) =>
      _$ProjectStatsDtoFromJson(json);

  factory ProjectStatsDto.fromEntity(ProjectStatsEntity entity) {
    return ProjectStatsDto(
      budgetUsed: entity.budgetUsed,
      budgetTotal: entity.budgetTotal,
      budgetCurrency: entity.budgetCurrency,
      progressPercentage: entity.progressPercentage,
      tasksCompleted: entity.tasksCompleted,
      tasksTotal: entity.tasksTotal,
    );
  }

  ProjectStatsEntity toEntity() {
    return ProjectStatsEntity(
      budgetUsed: budgetUsed,
      budgetTotal: budgetTotal,
      budgetCurrency: budgetCurrency,
      progressPercentage: progressPercentage,
      tasksCompleted: tasksCompleted,
      tasksTotal: tasksTotal,
    );
  }
}
