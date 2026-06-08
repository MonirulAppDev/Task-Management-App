class ProfileSummaryEntity {
  final String name;
  final String role;
  final String email;
  final double completionPercentage;

  const ProfileSummaryEntity({
    required this.name,
    required this.role,
    required this.email,
    required this.completionPercentage,
  });

  ProfileSummaryEntity copyWith({
    String? name,
    String? role,
    String? email,
    double? completionPercentage,
  }) {
    return ProfileSummaryEntity(
      name: name ?? this.name,
      role: role ?? this.role,
      email: email ?? this.email,
      completionPercentage: completionPercentage ?? this.completionPercentage,
    );
  }
}
