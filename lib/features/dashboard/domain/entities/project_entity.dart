import 'progress_segment_entity.dart';

class ProjectEntity {
  final String title;
  final String initials;
  final String status;
  final int totalTasks;
  final int percentage;
  final int backlog;
  final int inProgress;
  final int review;
  final int done;
  final List<ProgressSegmentEntity> progressSegments;

  const ProjectEntity({
    required this.title,
    required this.initials,
    required this.status,
    required this.totalTasks,
    required this.percentage,
    required this.backlog,
    required this.inProgress,
    required this.review,
    required this.done,
    required this.progressSegments,
  });

  ProjectEntity copyWith({
    String? title,
    String? initials,
    String? status,
    int? totalTasks,
    int? percentage,
    int? backlog,
    int? inProgress,
    int? review,
    int? done,
    List<ProgressSegmentEntity>? progressSegments,
  }) {
    return ProjectEntity(
      title: title ?? this.title,
      initials: initials ?? this.initials,
      status: status ?? this.status,
      totalTasks: totalTasks ?? this.totalTasks,
      percentage: percentage ?? this.percentage,
      backlog: backlog ?? this.backlog,
      inProgress: inProgress ?? this.inProgress,
      review: review ?? this.review,
      done: done ?? this.done,
      progressSegments: progressSegments ?? this.progressSegments,
    );
  }
}
