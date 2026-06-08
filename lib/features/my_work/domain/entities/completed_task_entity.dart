class CompletedTaskEntity {
  final String title;
  final String subtitle;
  final String date;

  const CompletedTaskEntity({
    required this.title,
    required this.subtitle,
    required this.date,
  });

  CompletedTaskEntity copyWith({
    String? title,
    String? subtitle,
    String? date,
  }) {
    return CompletedTaskEntity(
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      date: date ?? this.date,
    );
  }
}
