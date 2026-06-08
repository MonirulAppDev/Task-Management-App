class ProjectEntity {
  final String id;
  final String initial;
  final String title;
  final double progress;
  final String status;
  final int taskCount;

  const ProjectEntity({
    required this.id,
    required this.initial,
    required this.title,
    required this.progress,
    required this.status,
    required this.taskCount,
  });

  ProjectEntity copyWith({
    String? id,
    String? initial,
    String? title,
    double? progress,
    String? status,
    int? taskCount,
  }) {
    return ProjectEntity(
      id: id ?? this.id,
      initial: initial ?? this.initial,
      title: title ?? this.title,
      progress: progress ?? this.progress,
      status: status ?? this.status,
      taskCount: taskCount ?? this.taskCount,
    );
  }
}
