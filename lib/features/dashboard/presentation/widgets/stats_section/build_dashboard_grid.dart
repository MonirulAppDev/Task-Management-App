import 'dart:ui';

import 'package:flutter/material.dart';

import '../../../../../core/extensions/context_extensions.dart';

class BuildDashboardGrid extends StatelessWidget {
  const BuildDashboardGrid({super.key});

  @override
  Widget build(BuildContext context) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      mainAxisSpacing: 16,
      crossAxisSpacing: 16,
      children: [
        _buildDashboardCard(
          context,
          title: 'Projects',
          icon: Icons.folder_open,
          color: Colors.blue,
        ),
        _buildDashboardCard(
          context,
          title: 'Tasks',
          icon: Icons.checklist,
          color: Colors.orange,
        ),
        _buildDashboardCard(
          context,
          title: 'Team',
          icon: Icons.group,
          color: Colors.purple,
        ),
        _buildDashboardCard(
          context,
          title: 'Reports',
          icon: Icons.pie_chart,
          color: Colors.teal,
        ),
      ],
    );
  }
}

Widget _buildDashboardCard(
    BuildContext context, {
      required String title,
      required IconData icon,
      required Color color,
    }) {
  final cardTheme = context.theme.cardTheme;
  final cardShape = cardTheme.shape as RoundedRectangleBorder;

  return ClipRRect(
    borderRadius: cardShape.borderRadius,
    child: BackdropFilter(
      filter: ImageFilter.blur(sigmaX: 8.0, sigmaY: 8.0),
      child: Container(
        decoration: BoxDecoration(
          color: cardTheme.color,
          borderRadius: cardShape.borderRadius,
          border: Border.fromBorderSide(cardShape.side),
        ),
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: () {
              context.showHelp('Feature "$title" is coming soon!');
            },
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    icon,
                    size: 32,
                    color: color,
                  ),
                  const SizedBox(height: 12),
                  Text(
                    title,
                    style: context.textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}