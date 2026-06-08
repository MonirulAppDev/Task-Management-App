import 'package:flutter/material.dart';
import '../../domain/models/meeting_model.dart';
import 'meeting_card.dart';

class MeetingList extends StatelessWidget {
  const MeetingList({super.key});

  static const List<MeetingModel> _dummyMeetings = [
    MeetingModel(
      id: '1',
      title: 'Concept Design Review',
      location: 'Gulshan Tower Complex',
      date: 'May 16, 2026',
      time: '2:00 PM - 3:30 PM',
      type: 'VIDEO CALL',
      attendeeInitials: ['AH', 'KH', 'RA'],
      status: 'Scheduled',
    ),
    MeetingModel(
      id: '2',
      title: 'Structural Site Visit',
      location: 'Mirpur Community Center',
      date: 'May 16, 2026',
      time: '10:00 AM - 12:00 PM',
      type: 'ON-SITE',
      attendeeInitials: ['AH', 'TC'],
      status: 'Scheduled',
    ),
    MeetingModel(
      id: '3',
      title: 'MEP Coordination Meeting',
      location: 'Dhaka Waterfront Pavilion',
      date: 'May 16, 2026',
      time: '3:30 PM - 4:30 PM',
      type: 'OFFICE',
      attendeeInitials: ['KH', 'FK', 'AH'],
      status: 'Pending',
    ),
    MeetingModel(
      id: '4',
      title: 'Client Presentation - Phase 1',
      location: 'Banani Residence',
      date: 'May 17, 2026',
      time: '11:00 AM - 12:30 PM',
      type: 'VIDEO CALL',
      attendeeInitials: ['SD', 'AH'],
      status: 'Confirmed',
    ),
    MeetingModel(
      id: '5',
      title: 'Budget & Procurement Sync',
      location: 'Gulshan Tower Complex',
      date: 'May 18, 2026',
      time: '9:00 AM - 10:00 AM',
      type: 'OFFICE',
      attendeeInitials: ['FK', 'RA', 'AH'],
      status: 'Scheduled',
    ),
    MeetingModel(
      id: '6',
      title: 'Landscape Design Workshop',
      location: 'Dhaka Waterfront Pavilion',
      date: 'May 19, 2026',
      time: '2:00 PM - 4:00 PM',
      type: 'WORKSHOP',
      attendeeInitials: ['TC', 'SD', 'AH'],
      status: 'Draft',
    ),
    MeetingModel(
      id: '7',
      title: 'Interior Material Selection',
      location: 'Banani Residence',
      date: 'May 20, 2026',
      time: '11:00 AM - 1:00 PM',
      type: 'VENDOR SITE',
      attendeeInitials: ['SD', 'TC'],
      status: 'Confirmed',
    ),
    MeetingModel(
      id: '8',
      title: 'Final Architectural Review',
      location: 'Mirpur Community Center',
      date: 'May 21, 2026',
      time: '3:00 PM - 5:00 PM',
      type: 'OFFICE',
      attendeeInitials: ['AH', 'KH', 'RA', 'SD'],
      extraAttendeesCount: 1,
      status: 'Scheduled',
    ),
    MeetingModel(
      id: '9',
      title: 'Electrical Load Planning',
      location: 'Gulshan Tower Complex',
      date: 'May 22, 2026',
      time: '10:00 AM - 11:30 AM',
      type: 'VIDEO CALL',
      attendeeInitials: ['FK', 'TC'],
      status: 'Scheduled',
    ),
    MeetingModel(
      id: '10',
      title: 'Site Safety Briefing',
      location: 'Mirpur Community Center',
      date: 'May 23, 2026',
      time: '8:30 AM - 9:30 AM',
      type: 'ON-SITE',
      attendeeInitials: ['AH', 'FK', 'TC', 'RA', 'KH'],
      extraAttendeesCount: 2,
      status: 'Mandatory',
    ),
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: const EdgeInsets.only(top: 24, bottom: 80),
      itemCount: _dummyMeetings.length,
      itemBuilder: (context, index) {
        return MeetingCard(meeting: _dummyMeetings[index]);
      },
    );
  }
}
