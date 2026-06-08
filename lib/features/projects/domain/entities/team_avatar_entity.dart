class TeamAvatarEntity {
  final String initials;
  final String color;
  final String? textColor;

  const TeamAvatarEntity({
    required this.initials,
    required this.color,
    this.textColor,
  });

  TeamAvatarEntity copyWith({
    String? initials,
    String? color,
    String? textColor,
  }) {
    return TeamAvatarEntity(
      initials: initials ?? this.initials,
      color: color ?? this.color,
      textColor: textColor ?? this.textColor,
    );
  }
}
