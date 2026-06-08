import 'package:flutter/material.dart';

class ProjectProgressBarSegment extends StatelessWidget {
  final int flex;
  final Color color;
  final bool isFirst;
  final bool isLast;

  const ProjectProgressBarSegment({
    super.key,
    required this.flex,
    required this.color,
    this.isFirst = false,
    this.isLast = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        height: 6,
        decoration: BoxDecoration(
          color: color,
          borderRadius: BorderRadius.horizontal(
            left: isFirst ? const Radius.circular(3) : Radius.zero,
            right: isLast ? const Radius.circular(3) : Radius.zero,
          ),
        ),
      ),
    );
  }
}
