import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../widgets/activity_timeline_section/activity_timeline_section.dart';
import '../widgets/completed_tasks_section/completed_tasks_section.dart';
import '../widgets/current_tasks_section/current_tasks_section.dart';
import '../widgets/profile_summary_section/profile_summary_section.dart';
import '../widgets/work_stats_section/work_stats_section.dart';

@RoutePage()
class MyWorkScreen extends ConsumerWidget {
  const MyWorkScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Text(
          'My Work',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF0A3622),
          ),
        ),
        onNotificationPressed: () => context.showInfo('No new notifications'),
      ),
      body: const SingleChildScrollView(
        padding: const EdgeInsets.only(
          left: 16,
          right: 16,
          top: 16,
          bottom: 32,
        ),
        child: Column(
          children: [
            ProfileSummarySection(),
            SizedBox(height: 24),
            WorkStatsSection(),
            SizedBox(height: 24),
            CurrentTasksSection(),
            SizedBox(height: 24),
            CompletedTasksSection(),
            SizedBox(height: 24),
            ActivityTimelineSection(),
          ],
        ),
      ),
    );
  }
}
