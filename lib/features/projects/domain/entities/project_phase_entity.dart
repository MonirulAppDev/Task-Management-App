class ProjectPhaseEntity {
  final String name;
  final int percentage;

  const ProjectPhaseEntity({
    required this.name,
    required this.percentage,
  });

  ProjectPhaseEntity copyWith({
    String? name,
    int? percentage,
  }) {
    return ProjectPhaseEntity(
      name: name ?? this.name,
      percentage: percentage ?? this.percentage,
    );
  }
}
