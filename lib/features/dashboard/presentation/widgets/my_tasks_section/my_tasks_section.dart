import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../providers/dashboard_notifier.dart';
import '../common/build_glass_section.dart';
import '../common/section_header.dart';
import 'task_list_item.dart';

class MyTasksSection extends ConsumerWidget {
  const MyTasksSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(dashboardProvider);

    return BuildGlassSection(
      child: dashboardState.tasks.when(
        data: (tasks) => Column(
          children: [
            SectionHeader(
              title: 'My Tasks',
              trailing: Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  border: Border.all(color: Colors.grey.withValues(alpha: 0.3)),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  '${tasks.length} active',
                  style: const TextStyle(fontSize: 10, color: Colors.grey),
                ),
              ),
              actionText: 'View all',
            ),
            if (tasks.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('No active tasks'),
              )
            else
              ...tasks.asMap().entries.map((entry) {
                final index = entry.key;
                final task = entry.value;
                return Column(
                  children: [
                    TaskListItem(
                      title: task.title,
                      subtitle: task.subtitle,
                      tags: task.tags,
                      status: task.status,
                      statusColor: Color(
                        int.parse(
                          task.statusColorHex.replaceFirst('#', '0xFF'),
                        ),
                      ),
                    ),
                    if (index < tasks.length - 1)
                      const Divider(height: 1, color: Colors.black12),
                  ],
                );
              }),
          ],
        ),
        loading: () => const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(child: Text('Error loading tasks: $error')),
        ),
      ),
    );
  }
}
