import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/models/meeting_model.dart';

class MeetingAttendeesList extends StatelessWidget {
  final MeetingModel meeting;

  const MeetingAttendeesList({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return SizedBox(
      height: 28,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        itemCount: meeting.attendeeInitials.length + (meeting.extraAttendeesCount > 0 ? 1 : 0),
        itemBuilder: (context, index) {
          if (index == meeting.attendeeInitials.length) {
            // Extra attendees bubble
            return Align(
              widthFactor: 0.7,
              child: CircleAvatar(
                radius: 14,
                backgroundColor: const Color(0xFF0A3622),
                child: Text(
                  '+${meeting.extraAttendeesCount}',
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 10,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            );
          }

          return Align(
            widthFactor: 0.7,
            child: Container(
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: isDark ? const Color(0xFF1E1E1E) : Colors.white,
                  width: 2,
                ),
              ),
              child: CircleAvatar(
                radius: 13,
                backgroundColor: Colors.grey[300],
                child: Text(
                  meeting.attendeeInitials[index],
                  style: TextStyle(
                    color: Colors.grey[800],
                    fontSize: 9,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
