class ActivityTimelineEntity {
  final String icon;
  final String iconColor;
  final String iconBgColor;
  final String title;
  final String subtitle;

  const ActivityTimelineEntity({
    required this.icon,
    required this.iconColor,
    required this.iconBgColor,
    required this.title,
    required this.subtitle,
  });

  ActivityTimelineEntity copyWith({
    String? icon,
    String? iconColor,
    String? iconBgColor,
    String? title,
    String? subtitle,
  }) {
    return ActivityTimelineEntity(
      icon: icon ?? this.icon,
      iconColor: iconColor ?? this.iconColor,
      iconBgColor: iconBgColor ?? this.iconBgColor,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
    );
  }
}
