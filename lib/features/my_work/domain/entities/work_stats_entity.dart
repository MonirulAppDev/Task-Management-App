class WorkStatsEntity {
  final int totalTasks;
  final int completedTasks;
  final int inProgressTasks;
  final int overdueTasks;

  const WorkStatsEntity({
    required this.totalTasks,
    required this.completedTasks,
    required this.inProgressTasks,
    required this.overdueTasks,
  });

  WorkStatsEntity copyWith({
    int? totalTasks,
    int? completedTasks,
    int? inProgressTasks,
    int? overdueTasks,
  }) {
    return WorkStatsEntity(
      totalTasks: totalTasks ?? this.totalTasks,
      completedTasks: completedTasks ?? this.completedTasks,
      inProgressTasks: inProgressTasks ?? this.inProgressTasks,
      overdueTasks: overdueTasks ?? this.overdueTasks,
    );
  }
}
