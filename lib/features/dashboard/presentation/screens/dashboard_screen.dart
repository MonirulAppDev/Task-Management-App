import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../core/extensions/context_extensions.dart';
import '../../../../core/widgets/primary_appbar.dart';
import '../../../../core/widgets/primary_scaffold.dart';
import '../../../auth/presentation/providers/auth_notifier.dart';
import '../providers/dashboard_notifier.dart';
import '../widgets/activity_section/activity_section.dart';
import '../widgets/common/build_glass_section.dart';
import '../widgets/deadline_section/deadline_section.dart';
import '../widgets/disciplines_section/disciplines_section.dart';
import '../widgets/my_projects_section/my_projects_section.dart';
import '../widgets/my_tasks_section/my_tasks_section.dart';
import '../widgets/stats_section/stat_card.dart';
import '../widgets/task_distribution_section/task_distribution_section.dart';

@RoutePage()
class DashboardScreen extends ConsumerWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final authState = ref.watch(authProvider);
    final dashboardState = ref.watch(dashboardProvider);
    final user = ref.watch(authProvider.select((value) => value.user));
    final isDark = context.isDarkMode;
    final theme = context.theme;

    return PrimaryScaffold(
      appBar: PrimaryAppbar(
        title: Text(
          'Dashboard',
          style: TextStyle(
            fontSize: 28,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF0A3622),
          ),
        ),
        onNotificationPressed: () => context.showInfo('No new notifications'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.only(left: 16, right: 16, bottom: 30),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Stats Section
            dashboardState.stats.when(
              data: (stats) => Column(
                children: [
                  // Completion Card
                  BuildGlassSection(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 24,
                      vertical: 20,
                    ),
                    child: SizedBox(
                      width: double.infinity,
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.end,
                        children: [
                          Text(
                            '${stats.completionPercentage}%',
                            style: TextStyle(
                              fontSize: 64,
                              fontWeight: FontWeight.w300,
                              color: isDark
                                  ? Colors.white
                                  : const Color(0xFF2D3436),
                              fontFamily: 'serif',
                              height: 1.0,
                            ),
                          ),
                          Text(
                            'MY COMPLETION',
                            style: context.textTheme.labelSmall?.copyWith(
                              color: Colors.black45,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 1.0,
                              fontSize: 9,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  const SizedBox(height: 16),

                  // Stats Grid
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 2,
                    mainAxisSpacing: 12,
                    crossAxisSpacing: 12,
                    childAspectRatio: 1.0,
                    children: [
                      StatCard(
                        title: 'My Tasks',
                        value: '${stats.myTasks.count}',
                        subtitle: stats.myTasks.subtitle,
                        icon: Icons.auto_awesome_outlined,
                        color: const Color(0xFFB4E4D0),
                        textColor: const Color(0xFF0A5C43),
                      ),
                      StatCard(
                        title: 'In Progress',
                        value: '${stats.inProgress.count}',
                        subtitle: stats.inProgress.subtitle,
                        icon: Icons.access_time,
                      ),
                      StatCard(
                        title: 'Completed',
                        value: '${stats.completed.count}',
                        subtitle: stats.completed.subtitle,
                        icon: Icons.check,
                      ),
                      StatCard(
                        title: 'Overdue',
                        value: '${stats.overdue.count}',
                        subtitle: stats.overdue.subtitle,
                        icon: Icons.report_gmailerrorred,
                        color: const Color(0xFFF16A5E),
                        textColor: Colors.white,
                      ),
                    ],
                  ),
                ],
              ),
              loading: () => const Center(
                child: Padding(
                  padding: EdgeInsets.all(32.0),
                  child: CircularProgressIndicator(),
                ),
              ),
              error: (error, stack) => Center(
                child: Padding(
                  padding: const EdgeInsets.all(32.0),
                  child: Text('Error loading stats: $error'),
                ),
              ),
            ),

            const SizedBox(height: 32),

            // My Tasks Section
            const MyTasksSection(),

            const SizedBox(height: 32),

            // My Projects Section
            const MyProjectsSection(),

            const SizedBox(height: 32),

            // Task Distribution Section
            const TaskDistributionSection(),

            const SizedBox(height: 32),

            // Disciplines Section
            const DisciplinesSection(),

            const SizedBox(height: 32),

            // Activity Section
            const ActivitySection(),

            const SizedBox(height: 32),

            // Deadline Section
            const DeadlineSection(),
          ],
        ),
      ),
    );
  }
}
