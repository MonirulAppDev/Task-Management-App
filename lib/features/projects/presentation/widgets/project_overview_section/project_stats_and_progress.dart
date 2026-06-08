import 'package:flutter/material.dart';
import '../../../../../core/theme/app_colors.dart';
import '../../../domain/entities/project_stats_entity.dart';
import 'project_stat_item.dart';

class ProjectStatsAndProgress extends StatelessWidget {
  final ProjectStatsEntity stats;

  const ProjectStatsAndProgress({
    super.key,
    required this.stats,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        ProjectStatItem(
          label: 'BUDGET',
          value: '${stats.budgetCurrency}${stats.budgetUsed} / ${stats.budgetCurrency}${stats.budgetTotal}',
          icon: Icons.account_balance_wallet_outlined,
          color: const Color(0xFF0984E3),
        ),
        ProjectStatItem(
          label: 'PROGRESS',
          value: '${stats.progressPercentage}%',
          icon: Icons.show_chart,
          color: AppColors.forestGreen,
        ),
        ProjectStatItem(
          label: 'TASKS',
          value: '${stats.tasksCompleted}/${stats.tasksTotal}',
          icon: Icons.task_alt,
          color: const Color(0xFF6C5CE7),
        ),
      ],
    );
  }
}
