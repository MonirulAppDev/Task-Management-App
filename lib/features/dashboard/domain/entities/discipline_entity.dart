class DisciplineEntity {
  final String name;
  final int count;
  final String colorHex;

  const DisciplineEntity({
    required this.name,
    required this.count,
    required this.colorHex,
  });

  DisciplineEntity copyWith({
    String? name,
    int? count,
    String? colorHex,
  }) {
    return DisciplineEntity(
      name: name ?? this.name,
      count: count ?? this.count,
      colorHex: colorHex ?? this.colorHex,
    );
  }
}
