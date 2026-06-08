import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class ProjectTitleAndDescription extends StatelessWidget {
  final String title;
  final String description;

  const ProjectTitleAndDescription({
    super.key,
    required this.title,
    required this.description,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          title,
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            fontFamily: 'serif',
            color: context.isDarkMode ? Colors.white : const Color(0xFF2D3436),
          ),
        ),
        const SizedBox(height: 12),
        Text(
          description,
          style: TextStyle(
            fontSize: 13,
            color: context.isDarkMode ? Colors.white70 : const Color(0xFF636E72),
            height: 1.5,
          ),
        ),
      ],
    );
  }
}
