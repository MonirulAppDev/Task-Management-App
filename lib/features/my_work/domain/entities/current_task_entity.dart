class CurrentTaskEntity {
  final String title;
  final String subtitle;
  final String priority;
  final String status;

  const CurrentTaskEntity({
    required this.title,
    required this.subtitle,
    required this.priority,
    required this.status,
  });

  CurrentTaskEntity copyWith({
    String? title,
    String? subtitle,
    String? priority,
    String? status,
  }) {
    return CurrentTaskEntity(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      priority: priority ?? this.priority,
      status: status ?? this.status,
    );
  }
}
