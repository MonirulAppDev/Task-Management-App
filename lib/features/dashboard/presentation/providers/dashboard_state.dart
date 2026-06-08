import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/activity_entity.dart';
import '../../domain/entities/deadline_entity.dart';
import '../../domain/entities/dashboard_stats_entity.dart';
import '../../domain/entities/discipline_entity.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/task_distribution_entity.dart';
import '../../domain/entities/task_entity.dart';

class DashboardState {
  final String? currentDateTime;
  final AsyncValue<DashboardStatsEntity> stats;
  final AsyncValue<List<TaskEntity>> tasks;
  final AsyncValue<List<ProjectEntity>> projects;
  final AsyncValue<TaskDistributionEntity> taskDistribution;
  final AsyncValue<List<DisciplineEntity>> disciplines;
  final AsyncValue<List<ActivityEntity>> activities;
  final AsyncValue<List<DeadlineEntity>> deadlines;

  const DashboardState({
    this.currentDateTime,
    this.stats = const AsyncValue.loading(),
    this.tasks = const AsyncValue.loading(),
    this.projects = const AsyncValue.loading(),
    this.taskDistribution = const AsyncValue.loading(),
    this.disciplines = const AsyncValue.loading(),
    this.activities = const AsyncValue.loading(),
    this.deadlines = const AsyncValue.loading(),
  });

  DashboardState copyWith({
    String? currentDateTime,
    AsyncValue<DashboardStatsEntity>? stats,
    AsyncValue<List<TaskEntity>>? tasks,
    AsyncValue<List<ProjectEntity>>? projects,
    AsyncValue<TaskDistributionEntity>? taskDistribution,
    AsyncValue<List<DisciplineEntity>>? disciplines,
    AsyncValue<List<ActivityEntity>>? activities,
    AsyncValue<List<DeadlineEntity>>? deadlines,
  }) {
    return DashboardState(
      currentDateTime: currentDateTime ?? this.currentDateTime,
      stats: stats ?? this.stats,
      tasks: tasks ?? this.tasks,
      projects: projects ?? this.projects,
      taskDistribution: taskDistribution ?? this.taskDistribution,
      disciplines: disciplines ?? this.disciplines,
      activities: activities ?? this.activities,
      deadlines: deadlines ?? this.deadlines,
    );
  }
}
