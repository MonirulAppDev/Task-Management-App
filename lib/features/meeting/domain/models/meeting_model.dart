class MeetingModel {
  final String id;
  final String title;
  final String location;
  final String date;
  final String time;
  final String type;
  final List<String> attendeeInitials;
  final int extraAttendeesCount;
  final String status;

  const MeetingModel({
    required this.id,
    required this.title,
    required this.location,
    required this.date,
    required this.time,
    required this.type,
    required this.attendeeInitials,
    this.extraAttendeesCount = 0,
    required this.status,
  });
}
