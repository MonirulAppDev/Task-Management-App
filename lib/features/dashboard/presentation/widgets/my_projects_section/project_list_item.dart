import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';
import 'progress_segment.dart';
import 'project_progress_bar.dart';
import '../stats_section/task_stat.dart';

class ProjectListItem extends StatelessWidget {
  final String title;
  final String initials;
  final String status;
  final int totalTasks;
  final int percentage;
  final int backlog;
  final int inProgress;
  final int review;
  final int done;
  final List<ProgressSegment> progressSegments;

  const ProjectListItem({
    super.key,
    required this.title,
    required this.initials,
    required this.status,
    required this.totalTasks,
    required this.percentage,
    required this.backlog,
    required this.inProgress,
    required this.review,
    required this.done,
    required this.progressSegments,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isDark ? Colors.white.withValues(alpha: 0.05) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          if (!isDark)
            BoxShadow(
              color: Colors.black.withValues(alpha: 0.03),
              blurRadius: 10,
              offset: const Offset(0, 4),
            ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: const BoxDecoration(
                  color: Color(0xFF0A5C43),
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  title,
                  style: context.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w700,
                    fontSize: 14,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                decoration: BoxDecoration(
                  color: const Color(0xFFB4E4D0),
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  status,
                  style: const TextStyle(
                    fontSize: 10,
                    color: Color(0xFF0A5C43),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
                decoration: BoxDecoration(
                  color: isDark ? Colors.grey[800] : Colors.grey[100],
                  borderRadius: BorderRadius.circular(4),
                ),
                child: Text(
                  initials,
                  style: TextStyle(
                    fontSize: 10,
                    color: isDark ? Colors.white70 : Colors.black87,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            '- $totalTasks tasks',
            style: TextStyle(
              fontSize: 11,
              color: isDark ? Colors.white54 : Colors.black54,
            ),
          ),
          const SizedBox(height: 12),
          Text(
            '$percentage%',
            style: const TextStyle(
              fontSize: 28,
              fontFamily: 'serif',
              color: Color(0xFF0A5C43),
            ),
          ),
          const SizedBox(height: 8),
          ProjectProgressBar(progressSegments: progressSegments),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              TaskStat(text: '$backlog backlog'),
              TaskStat(text: '$inProgress in progress'),
              TaskStat(text: '$review review'),
              TaskStat(text: '$done done'),
            ],
          ),
        ],
      ),
    );
  }
}
