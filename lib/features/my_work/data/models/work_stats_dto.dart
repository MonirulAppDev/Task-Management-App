import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/work_stats_entity.dart';

part 'work_stats_dto.freezed.dart';
part 'work_stats_dto.g.dart';

@freezed
abstract class WorkStatsDto with _$WorkStatsDto {
  const factory WorkStatsDto({
    required int totalTasks,
    required int completedTasks,
    required int inProgressTasks,
    required int overdueTasks,
  }) = _WorkStatsDto;

  const WorkStatsDto._();

  factory WorkStatsDto.fromJson(Map<String, dynamic> json) =>
      _$WorkStatsDtoFromJson(json);

  WorkStatsEntity toEntity() {
    return WorkStatsEntity(
      totalTasks: totalTasks,
      completedTasks: completedTasks,
      inProgressTasks: inProgressTasks,
      overdueTasks: overdueTasks,
    );
  }

  factory WorkStatsDto.fromEntity(WorkStatsEntity entity) {
    return WorkStatsDto(
      totalTasks: entity.totalTasks,
      completedTasks: entity.completedTasks,
      inProgressTasks: entity.inProgressTasks,
      overdueTasks: entity.overdueTasks,
    );
  }
}
