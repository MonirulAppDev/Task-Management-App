import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../domain/entities/project_entity.dart';
import '../providers/projects_notifier.dart';
import '../widgets/project_item.dart';

@RoutePage()
class ProjectsScreen extends ConsumerWidget {
  const ProjectsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final projectsState = ref.watch(projectsProvider).projects;

    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Text(
          'Projects',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF0A3622),
          ),
        ),
        onNotificationPressed: () => context.showInfo('No new notifications'),
      ),
      body: projectsState.when(
        data: (List<ProjectEntity> projects) {
          if (projects.isEmpty) {
            return const Center(child: Text('No projects found.'));
          }
          return ListView.builder(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            itemCount: projects.length,
            itemBuilder: (context, index) {
              final project = projects[index];
              return ProjectItem(
                initial: project.initial,
                title: project.title,
                progress: project.progress,
                status: project.status,
                taskCount: project.taskCount,
              );
            },
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
