import 'package:flutter/material.dart';

class ProjectPhaseStep extends StatelessWidget {
  final bool isCompleted;
  final String? text;
  final Color color;
  final Color? textColor;
  final Color? borderColor;

  const ProjectPhaseStep({
    super.key,
    this.isCompleted = false,
    this.text,
    required this.color,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 32,
      height: 32,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: borderColor != null
            ? Border.all(color: borderColor!, width: 2)
            : null,
        boxShadow: [
          if (borderColor == null)
            BoxShadow(
              color: color.withValues(alpha: 0.3),
              blurRadius: 8,
              offset: const Offset(0, 2),
            ),
        ],
      ),
      alignment: Alignment.center,
      child: isCompleted
          ? const Icon(Icons.check, color: Colors.white, size: 18)
          : Text(
              text ?? '',
              style: TextStyle(
                color: textColor ?? Colors.white,
                fontWeight: FontWeight.w900,
                fontSize: 10,
              ),
            ),
    );
  }
}
