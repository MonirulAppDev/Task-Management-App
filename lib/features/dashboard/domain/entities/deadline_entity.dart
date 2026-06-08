class DeadlineEntity {
  final int daysOverdue;
  final String taskName;
  final String projectName;

  const DeadlineEntity({
    required this.daysOverdue,
    required this.taskName,
    required this.projectName,
  });

  DeadlineEntity copyWith({
    int? daysOverdue,
    String? taskName,
    String? projectName,
  }) {
    return DeadlineEntity(
      daysOverdue: daysOverdue ?? this.daysOverdue,
      taskName: taskName ?? this.taskName,
      projectName: projectName ?? this.projectName,
    );
  }
}
