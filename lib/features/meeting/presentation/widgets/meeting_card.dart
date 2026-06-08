import 'package:flutter/material.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../domain/models/meeting_model.dart';

import '../../../dashboard/presentation/widgets/common/build_glass_section.dart';

import 'meeting_card_header.dart';
import 'meeting_date_time_row.dart';
import 'meeting_type_chip.dart';
import 'meeting_status_chip.dart';
import 'meeting_attendees_list.dart';

class MeetingCard extends StatelessWidget {
  final MeetingModel meeting;

  const MeetingCard({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    final theme = context.theme;

    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: BuildGlassSection(
        borderRadius: BorderRadius.circular(16),
        padding: EdgeInsets.zero,
        child: Container(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              MeetingCardHeader(meeting: meeting),
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Divider(
                  height: 1,
                  color: theme.colorScheme.tertiary.withOpacity(0.1),
                ),
              ),
              MeetingDateTimeRow(date: meeting.date, time: meeting.time),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Row(
                    children: [
                      MeetingTypeChip(type: meeting.type),
                      const SizedBox(width: 8),
                      MeetingStatusChip(status: meeting.status),
                    ],
                  ),
                  MeetingAttendeesList(meeting: meeting),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
