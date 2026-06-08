class ProgressSegmentEntity {
  final double percentage;
  final String colorHex;

  const ProgressSegmentEntity({
    required this.percentage,
    required this.colorHex,
  });

  ProgressSegmentEntity copyWith({
    double? percentage,
    String? colorHex,
  }) {
    return ProgressSegmentEntity(
      percentage: percentage ?? this.percentage,
      colorHex: colorHex ?? this.colorHex,
    );
  }
}
