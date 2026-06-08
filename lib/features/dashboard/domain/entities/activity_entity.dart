class ActivityEntity {
  final String initials;
  final String action;
  final String time;

  const ActivityEntity({
    required this.initials,
    required this.action,
    required this.time,
  });

  ActivityEntity copyWith({
    String? initials,
    String? action,
    String? time,
  }) {
    return ActivityEntity(
      initials: initials ?? this.initials,
      action: action ?? this.action,
      time: time ?? this.time,
    );
  }
}
