import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/models/meeting_model.dart';

class MeetingCardHeader extends StatelessWidget {
  final MeetingModel meeting;

  const MeetingCardHeader({super.key, required this.meeting});

  IconData _getIconForType(String type) {
    if (type.toLowerCase().contains('video')) return Icons.videocam_outlined;
    if (type.toLowerCase().contains('site')) return Icons.location_on_outlined;
    return Icons.business_outlined;
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5E9),
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(
            _getIconForType(meeting.type),
            color: const Color(0xFF059669),
            size: 20,
          ),
        ),
        const SizedBox(width: 12),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                meeting.title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                meeting.location,
                style: TextStyle(
                  fontSize: 13,
                  color: isDark ? Colors.white70 : Colors.grey[600],
                ),
              ),
            ],
          ),
        ),
        IconButton(
          padding: EdgeInsets.zero,
          constraints: const BoxConstraints(),
          onPressed: () {},
          icon: Icon(
            Icons.more_vert,
            color: isDark ? Colors.white54 : Colors.grey[400],
          ),
        ),
      ],
    );
  }
}
