import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../../../core/extensions/context_extensions.dart';
import '../../../../dashboard/presentation/widgets/common/build_glass_section.dart';
import '../../providers/my_work_notifier.dart';
import 'activity_timeline_item.dart';

class ActivityTimelineSection extends ConsumerWidget {
  const ActivityTimelineSection({super.key});

  IconData _getIconData(String iconName) {
    switch (iconName) {
      case 'chat':
        return Icons.chat_bubble_outline;
      case 'add':
        return Icons.add;
      default:
        return Icons.circle;
    }
  }

  Color _getColor(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final isDark = context.isDarkMode;
    final activityTimelineState = ref.watch(myWorkProvider).activityTimeline;

    return BuildGlassSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'ACTIVITY TIMELINE',
            style: TextStyle(
              fontSize: 11,
              fontWeight: FontWeight.w900,
              letterSpacing: 1.2,
              color: isDark ? Colors.white : const Color(0xFF2D3436),
            ),
          ),
          const SizedBox(height: 24),
          activityTimelineState.when(
            data: (timelineItems) {
              if (timelineItems.isEmpty) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 24),
                  child: Center(child: Text('No activity timeline')),
                );
              }
              return Column(
                children: timelineItems.map((item) {
                  return ActivityTimelineItem(
                    icon: _getIconData(item.icon),
                    iconColor: _getColor(item.iconColor),
                    iconBgColor: _getColor(item.iconBgColor),
                    title: item.title,
                    subtitle: item.subtitle,
                    isLast: item == timelineItems.last,
                  );
                }).toList(),
              );
            },
            loading: () => const Padding(
              padding: EdgeInsets.symmetric(vertical: 24),
              child: Center(child: CircularProgressIndicator()),
            ),
            error: (error, stack) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 24),
              child: Center(child: Text('Error: $error')),
            ),
          ),
        ],
      ),
    );
  }
}
