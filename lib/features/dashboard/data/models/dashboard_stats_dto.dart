import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/dashboard_stats_entity.dart';
import 'dashboard_stat_item_dto.dart';

part 'dashboard_stats_dto.freezed.dart';
part 'dashboard_stats_dto.g.dart';

@freezed
abstract class DashboardStatsDto with _$DashboardStatsDto {
  const factory DashboardStatsDto({
    required int completionPercentage,
    required DashboardStatItemDto myTasks,
    required DashboardStatItemDto inProgress,
    required DashboardStatItemDto completed,
    required DashboardStatItemDto overdue,
  }) = _DashboardStatsDto;

  const DashboardStatsDto._();

  factory DashboardStatsDto.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatsDtoFromJson(json);

  factory DashboardStatsDto.fromEntity(DashboardStatsEntity entity) =>
      DashboardStatsDto(
        completionPercentage: entity.completionPercentage,
        myTasks: DashboardStatItemDto.fromEntity(entity.myTasks),
        inProgress: DashboardStatItemDto.fromEntity(entity.inProgress),
        completed: DashboardStatItemDto.fromEntity(entity.completed),
        overdue: DashboardStatItemDto.fromEntity(entity.overdue),
      );

  DashboardStatsEntity toEntity() => DashboardStatsEntity(
        completionPercentage: completionPercentage,
        myTasks: myTasks.toEntity(),
        inProgress: inProgress.toEntity(),
        completed: completed.toEntity(),
        overdue: overdue.toEntity(),
      );
}
