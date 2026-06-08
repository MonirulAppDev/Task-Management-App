import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'dart:math';
import '../../../../../core/extensions/context_extensions.dart';
import '../common/build_glass_section.dart';
import '../../providers/dashboard_notifier.dart';
import 'discipline_list_item.dart';

class DisciplinesSection extends ConsumerWidget {
  const DisciplinesSection({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final dashboardState = ref.watch(dashboardProvider);

    return BuildGlassSection(
      child: dashboardState.disciplines.when(
        data: (disciplines) {
          int maxCount = 0;
          for (var item in disciplines) {
            maxCount = max(maxCount, item.count);
          }
          // fallback to 1 to avoid division by zero
          if (maxCount == 0) maxCount = 1;

          return Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Disciplines',
                style: context.textTheme.titleMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 4),
              Text(
                'Task breakdown by field',
                style: context.textTheme.bodySmall?.copyWith(
                  color: isDark ? Colors.white60 : Colors.black54,
                  fontSize: 11,
                ),
              ),
              const SizedBox(height: 24),
              if (disciplines.isEmpty)
                const Center(
                  child: Padding(
                    padding: EdgeInsets.all(16.0),
                    child: Text('No disciplines found'),
                  ),
                )
              else
                ...disciplines.map((item) {
                  return Padding(
                    padding: EdgeInsets.only(
                      bottom: item == disciplines.last ? 0 : 20.0,
                    ),
                    child: DisciplineListItem(
                      name: item.name,
                      count: item.count,
                      colorHex: item.colorHex,
                      percentage: item.count / maxCount,
                    ),
                  );
                }),
            ],
          );
        },
        loading: () => const Padding(
          padding: EdgeInsets.all(32.0),
          child: Center(child: CircularProgressIndicator()),
        ),
        error: (error, stack) => Padding(
          padding: const EdgeInsets.all(32.0),
          child: Center(child: Text('Error loading disciplines: $error')),
        ),
      ),
    );
  }
}
