import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../domain/entities/current_task_entity.dart';
import '../../domain/entities/profile_summary_entity.dart';
import '../../domain/entities/work_stats_entity.dart';
import '../../domain/entities/completed_task_entity.dart';
import '../../domain/entities/activity_timeline_entity.dart';

class MyWorkState {
  final AsyncValue<ProfileSummaryEntity> profileSummary;
  final AsyncValue<WorkStatsEntity> workStats;
  final AsyncValue<List<CurrentTaskEntity>> currentTasks;
  final AsyncValue<List<CompletedTaskEntity>> completedTasks;
  final AsyncValue<List<ActivityTimelineEntity>> activityTimeline;

  const MyWorkState({
    this.profileSummary = const AsyncValue.loading(),
    this.workStats = const AsyncValue.loading(),
    this.currentTasks = const AsyncValue.loading(),
    this.completedTasks = const AsyncValue.loading(),
    this.activityTimeline = const AsyncValue.loading(),
  });

  MyWorkState copyWith({
    AsyncValue<ProfileSummaryEntity>? profileSummary,
    AsyncValue<WorkStatsEntity>? workStats,
    AsyncValue<List<CurrentTaskEntity>>? currentTasks,
    AsyncValue<List<CompletedTaskEntity>>? completedTasks,
    AsyncValue<List<ActivityTimelineEntity>>? activityTimeline,
  }) {
    return MyWorkState(
      profileSummary: profileSummary ?? this.profileSummary,
      workStats: workStats ?? this.workStats,
      currentTasks: currentTasks ?? this.currentTasks,
      completedTasks: completedTasks ?? this.completedTasks,
      activityTimeline: activityTimeline ?? this.activityTimeline,
    );
  }
}
