import 'package:flutter/material.dart';

class ProjectPhaseLine extends StatelessWidget {
  final Color color;

  const ProjectPhaseLine({super.key, required this.color});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: Container(
        height: 2,
        color: color,
      ),
    );
  }
}
