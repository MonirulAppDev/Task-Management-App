class KanbanTagEntity {
  final String label;
  final String color;
  final String backgroundColor;

  const KanbanTagEntity({
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  KanbanTagEntity copyWith({
    String? label,
    String? color,
    String? backgroundColor,
  }) {
    return KanbanTagEntity(
      label: label ?? this.label,
      color: color ?? this.color,
      backgroundColor: backgroundColor ?? this.backgroundColor,
    );
  }
}
