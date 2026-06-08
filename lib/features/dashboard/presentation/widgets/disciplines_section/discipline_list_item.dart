import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class DisciplineListItem extends StatelessWidget {
  final String name;
  final int count;
  final String colorHex;
  final double percentage; // A value between 0.0 and 1.0 to size the progress bar

  const DisciplineListItem({
    super.key,
    required this.name,
    required this.count,
    required this.colorHex,
    required this.percentage,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final color = Color(int.parse(colorHex.replaceFirst('#', '0xFF')));

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              name,
              style: context.textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white : Colors.black,
                fontWeight: FontWeight.w500,
                fontSize: 11,
              ),
            ),
            Text(
              '$count',
              style: context.textTheme.bodySmall?.copyWith(
                color: isDark ? Colors.white : Colors.black,
                fontWeight: FontWeight.bold,
                fontSize: 11,
              ),
            ),
          ],
        ),
        const SizedBox(height: 6),
        Container(
          height: 3,
          width: double.infinity,
          decoration: BoxDecoration(
            color: isDark ? Colors.white10 : Colors.black.withOpacity(0.05),
            borderRadius: BorderRadius.circular(2),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: FractionallySizedBox(
              widthFactor: percentage,
              child: Container(
                decoration: BoxDecoration(
                  color: color,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
