import 'dashboard_stat_item_entity.dart';

class DashboardStatsEntity {
  final int completionPercentage;
  final DashboardStatItemEntity myTasks;
  final DashboardStatItemEntity inProgress;
  final DashboardStatItemEntity completed;
  final DashboardStatItemEntity overdue;

  const DashboardStatsEntity({
    required this.completionPercentage,
    required this.myTasks,
    required this.inProgress,
    required this.completed,
    required this.overdue,
  });

  DashboardStatsEntity copyWith({
    int? completionPercentage,
    DashboardStatItemEntity? myTasks,
    DashboardStatItemEntity? inProgress,
    DashboardStatItemEntity? completed,
    DashboardStatItemEntity? overdue,
  }) {
    return DashboardStatsEntity(
      completionPercentage: completionPercentage ?? this.completionPercentage,
      myTasks: myTasks ?? this.myTasks,
      inProgress: inProgress ?? this.inProgress,
      completed: completed ?? this.completed,
      overdue: overdue ?? this.overdue,
    );
  }
}
