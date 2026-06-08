import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../providers/dashboard_notifier.dart';
import '../common/build_glass_section.dart';
import 'chart_segment.dart';
import 'donut_chart_painter.dart';
import 'legend_item.dart';

class TaskDistributionSection extends ConsumerWidget {
  const TaskDistributionSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final dashboardState = ref.watch(dashboardProvider);

    return BuildGlassSection(
      child: dashboardState.taskDistribution.when(
        data: (distribution) => Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'Task Distribution',
              style: context.textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
                fontSize: 14,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              'By status',
              style: context.textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white60 : Colors.black54,
                fontSize: 11,
              ),
            ),
            const SizedBox(height: 24),
            Center(
              child: SizedBox(
                height: 140,
                width: 140,
                child: Stack(
                  children: [
                    CustomPaint(
                      size: const Size(140, 140),
                      painter: DonutChartPainter(
                        segments: [
                          if (distribution.inProgress > 0)
                            ChartSegment(
                              value: distribution.inProgress.toDouble(),
                              color: Colors.blue,
                            ),
                          if (distribution.inReview > 0)
                            ChartSegment(
                              value: distribution.inReview.toDouble(),
                              color: Colors.orange,
                            ),
                          if (distribution.backlog > 0)
                            ChartSegment(
                              value: distribution.backlog.toDouble(),
                              color: const Color(0xFF555555),
                            ),
                          if (distribution.completed > 0)
                            ChartSegment(
                              value: distribution.completed.toDouble(),
                              color: const Color(0xFF10B981),
                            ),
                        ],
                        strokeWidth: 16,
                      ),
                    ),
                    Center(
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Text(
                            '${distribution.totalTasks}',
                            style: const TextStyle(
                              fontSize: 32,
                              fontFamily: 'serif',
                              height: 1,
                            ),
                          ),
                          Text(
                            'TASKS',
                            style: TextStyle(
                              fontSize: 9,
                              fontWeight: FontWeight.w600,
                              letterSpacing: 1,
                              color: isDark ? Colors.white60 : Colors.black54,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
            const SizedBox(height: 32),
            // Legend
            Row(
              children: [
                Expanded(
                  child: Column(
                    children: [
                      LegendItem(
                        title: 'Completed',
                        count: distribution.completed,
                        color: const Color(0xFF10B981),
                      ),
                      const SizedBox(height: 12),
                      LegendItem(
                        title: 'In Progress',
                        count: distribution.inProgress,
                        color: Colors.blue,
                      ),
                    ],
                  ),
                ),
                const SizedBox(width: 24),
                Expanded(
                  child: Column(
                    children: [
                      LegendItem(
                        title: 'In Review',
                        count: distribution.inReview,
                        color: Colors.orange,
                      ),
                      const SizedBox(height: 12),
                      LegendItem(
                        title: 'Backlog',
                        count: distribution.backlog,
                        color: const Color(0xFF555555),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ],
        ),
        loading: () => const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(child: Text('Error loading distribution: $error')),
        ),
      ),
    );
  }
}
