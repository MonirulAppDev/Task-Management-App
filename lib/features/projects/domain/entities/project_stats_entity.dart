class ProjectStatsEntity {
  final double budgetUsed;
  final double budgetTotal;
  final String budgetCurrency;
  final int progressPercentage;
  final int tasksCompleted;
  final int tasksTotal;

  const ProjectStatsEntity({
    required this.budgetUsed,
    required this.budgetTotal,
    required this.budgetCurrency,
    required this.progressPercentage,
    required this.tasksCompleted,
    required this.tasksTotal,
  });

  ProjectStatsEntity copyWith({
    double? budgetUsed,
    double? budgetTotal,
    String? budgetCurrency,
    int? progressPercentage,
    int? tasksCompleted,
    int? tasksTotal,
  }) {
    return ProjectStatsEntity(
      budgetUsed: budgetUsed ?? this.budgetUsed,
      budgetTotal: budgetTotal ?? this.budgetTotal,
      budgetCurrency: budgetCurrency ?? this.budgetCurrency,
      progressPercentage: progressPercentage ?? this.progressPercentage,
      tasksCompleted: tasksCompleted ?? this.tasksCompleted,
      tasksTotal: tasksTotal ?? this.tasksTotal,
    );
  }
}
