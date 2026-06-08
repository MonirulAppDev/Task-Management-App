import 'package:flutter/material.dart';
import 'progress_segment.dart';

class ProjectProgressBar extends StatelessWidget {
  final List<ProgressSegment> progressSegments;

  const ProjectProgressBar({super.key, required this.progressSegments});

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final totalWidth = constraints.maxWidth;
        return Container(
          height: 6,
          width: double.infinity,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(3),
          ),
          child: Row(
            children: progressSegments.map((segment) {
              return Container(
                width: totalWidth * segment.percentage,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  color: segment.color,
                  borderRadius: BorderRadius.circular(3),
                ),
              );
            }).toList(),
          ),
        );
      },
    );
  }
}
