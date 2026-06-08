import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/my_work_notifier.dart';
import 'work_stat_card.dart';

class WorkStatsSection extends ConsumerWidget {
  const WorkStatsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final workStatsState = ref.watch(myWorkProvider).workStats;

    return workStatsState.when(
      data: (stats) => GridView.count(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        crossAxisCount: 2,
        mainAxisSpacing: 16,
        crossAxisSpacing: 16,
        childAspectRatio: 1.5,
        children: [
          WorkStatCard(
            title: 'TOTAL TASKS',
            value: stats.totalTasks.toString(),
            backgroundColor: const Color(0xFF6366F1), // Indigo
          ),
          WorkStatCard(
            title: 'COMPLETED',
            value: stats.completedTasks.toString(),
            backgroundColor: const Color(0xFF10B981), // Green
          ),
          WorkStatCard(
            title: 'IN PROGRESS',
            value: stats.inProgressTasks.toString(),
            backgroundColor: const Color(0xFF3B82F6), // Blue
          ),
          WorkStatCard(
            title: 'OVERDUE',
            value: stats.overdueTasks.toString(),
            backgroundColor: const Color(0xFFF97316), // Orange
          ),
        ],
      ),
      loading: () => const Center(
        child: Padding(
          padding: EdgeInsets.all(24.0),
          child: CircularProgressIndicator(),
        ),
      ),
      error: (error, stack) =>
          Center(child: Text('Error loading stats: $error')),
    );
  }
}
