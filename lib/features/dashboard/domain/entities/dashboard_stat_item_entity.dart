class DashboardStatItemEntity {
  final int count;
  final String subtitle;

  const DashboardStatItemEntity({
    required this.count,
    required this.subtitle,
  });

  DashboardStatItemEntity copyWith({
    int? count,
    String? subtitle,
  }) {
    return DashboardStatItemEntity(
      count: count ?? this.count,
      subtitle: subtitle ?? this.subtitle,
    );
  }
}
