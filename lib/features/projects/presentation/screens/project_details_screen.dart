import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:auto_route/auto_route.dart';
import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../providers/projects_notifier.dart';
import '../widgets/project_overview_section/project_overview_section.dart';
import '../widgets/project_board_section/project_board_section.dart';

@RoutePage()
class ProjectDetailsScreen extends ConsumerStatefulWidget {
  const ProjectDetailsScreen({super.key});

  @override
  ConsumerState<ProjectDetailsScreen> createState() => _ProjectDetailsScreenState();
}

class _ProjectDetailsScreenState extends ConsumerState<ProjectDetailsScreen> {
  @override
  void initState() {
    super.initState();
    // Assuming we want to load project with ID '1' for now
    Future.microtask(() {
      ref.read(projectsProvider.notifier).loadProjectDetails('1');
    });
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final projectDetailsState = ref.watch(projectsProvider).projectDetails;

    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Row(
          children: [
            GestureDetector(
              onTap: () => context.router.maybePop(),
              child: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: isDark ? Colors.white12 : Colors.black12,
                ),
                child: Icon(
                  Icons.arrow_back,
                  size: 20,
                  color: isDark ? Colors.white : const Color(0xFF0A3622),
                ),
              ),
            ),
            const SizedBox(width: 12),
            Text(
              'Project Details',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                fontFamily: 'serif',
                color: isDark ? Colors.white : const Color(0xFF0A3622),
              ),
            ),
          ],
        ),
      ),
      body: projectDetailsState.when(
        data: (projectDetails) {
          return SingleChildScrollView(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 20.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  ProjectOverviewSection(projectDetails: projectDetails),
                  ProjectBoardSection(tasks: projectDetails.tasks),
                ],
              ),
            ),
          );
        },
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (error, stack) => Center(child: Text('Error: $error')),
      ),
    );
  }
}
