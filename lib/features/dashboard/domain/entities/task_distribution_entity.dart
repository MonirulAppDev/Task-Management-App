class TaskDistributionEntity {
  final int completed;
  final int inProgress;
  final int inReview;
  final int backlog;

  const TaskDistributionEntity({
    required this.completed,
    required this.inProgress,
    required this.inReview,
    required this.backlog,
  });

  int get totalTasks => completed + inProgress + inReview + backlog;

  TaskDistributionEntity copyWith({
    int? completed,
    int? inProgress,
    int? inReview,
    int? backlog,
  }) {
    return TaskDistributionEntity(
      completed: completed ?? this.completed,
      inProgress: inProgress ?? this.inProgress,
      inReview: inReview ?? this.inReview,
      backlog: backlog ?? this.backlog,
    );
  }
}
