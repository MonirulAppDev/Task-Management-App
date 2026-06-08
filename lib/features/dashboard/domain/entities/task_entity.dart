class TaskEntity {
  final String title;
  final String subtitle;
  final List<String> tags;
  final String status;
  final String statusColorHex;

  const TaskEntity({
    required this.title,
    required this.subtitle,
    required this.tags,
    required this.status,
    required this.statusColorHex,
  });

  TaskEntity copyWith({
    String? title,
    String? subtitle,
    List<String>? tags,
    String? status,
    String? statusColorHex,
  }) {
    return TaskEntity(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      tags: tags ?? this.tags,
      status: status ?? this.status,
      statusColorHex: statusColorHex ?? this.statusColorHex,
    );
  }
}
