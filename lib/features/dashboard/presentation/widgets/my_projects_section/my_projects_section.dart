import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../common/build_glass_section.dart';
import '../common/section_header.dart';
import '../../providers/dashboard_notifier.dart';
import 'project_list_item.dart';
import 'progress_segment.dart';

class MyProjectsSection extends ConsumerWidget {
  const MyProjectsSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dashboardState = ref.watch(dashboardProvider);

    return BuildGlassSection(
      child: dashboardState.projects.when(
        data: (projects) => Column(
          children: [
            SectionHeader(
              title: 'My Projects',
              trailing: Text(
                '${projects.length} assigned',
                style: const TextStyle(fontSize: 12, color: Colors.grey),
              ),
            ),
            const SizedBox(height: 16),
            if (projects.isEmpty)
              const Padding(
                padding: EdgeInsets.all(16.0),
                child: Text('No assigned projects'),
              )
            else
              ...projects.map((project) {
                return Column(
                  children: [
                    ProjectListItem(
                      title: project.title,
                      initials: project.initials,
                      status: project.status,
                      totalTasks: project.totalTasks,
                      percentage: project.percentage,
                      backlog: project.backlog,
                      inProgress: project.inProgress,
                      review: project.review,
                      done: project.done,
                      progressSegments: project.progressSegments
                          .map((segment) => ProgressSegment(
                                percentage: segment.percentage,
                                color: Color(int.parse(
                                    segment.colorHex.replaceFirst('#', '0xFF'))),
                              ))
                          .toList(),
                    ),
                    if (project != projects.last)
                      const SizedBox(height: 16), // space between projects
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
          child: Center(child: Text('Error loading projects: $error')),
        ),
      ),
    );
  }
}
