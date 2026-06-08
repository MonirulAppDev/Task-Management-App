import 'package:flutter/material.dart';

import '../../../../dashboard/presentation/widgets/common/build_glass_section.dart';
import '../../../domain/entities/project_details_entity.dart';
import 'project_phase_tracker.dart';
import 'project_stats_and_progress.dart';
import 'project_tags.dart';
import 'project_team_avatars.dart';
import 'project_title_and_description.dart';

class ProjectOverviewSection extends StatefulWidget {
  final ProjectDetailsEntity projectDetails;

  const ProjectOverviewSection({super.key, required this.projectDetails});

  @override
  State<ProjectOverviewSection> createState() => _ProjectOverviewSectionState();
}

class _ProjectOverviewSectionState extends State<ProjectOverviewSection> {
  bool _isExpanded = true;

  @override
  Widget build(BuildContext context) {
    return BuildGlassSection(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: ProjectTitleAndDescription(
                  title: widget.projectDetails.title,
                  description: widget.projectDetails.description,
                ),
              ),
              IconButton(
                icon: Icon(
                  _isExpanded
                      ? Icons.keyboard_arrow_up
                      : Icons.keyboard_arrow_down,
                  color: Theme.of(context).brightness == Brightness.dark
                      ? Colors.white70
                      : Colors.black54,
                ),
                onPressed: () {
                  setState(() {
                    _isExpanded = !_isExpanded;
                  });
                },
              ),
            ],
          ),
          AnimatedSize(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            child: _isExpanded
                ? Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 20),
                      ProjectTeamAvatars(
                        teamAvatars: widget.projectDetails.teamAvatars,
                      ),
                      const SizedBox(height: 24),
                      ProjectPhaseTracker(phase: widget.projectDetails.phase),
                      const SizedBox(height: 24),
                      ProjectTags(tags: widget.projectDetails.tags),
                      const SizedBox(height: 32),
                      ProjectStatsAndProgress(
                        stats: widget.projectDetails.stats,
                      ),
                    ],
                  )
                : const SizedBox.shrink(),
          ),
        ],
      ),
    );
  }
}
