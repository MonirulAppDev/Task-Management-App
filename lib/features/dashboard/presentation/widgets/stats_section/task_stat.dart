import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';

class TaskStat extends StatelessWidget {
  final String text;

  const TaskStat({super.key, required this.text});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    return Text(
      text,
      style: TextStyle(
        fontSize: 10,
        color: isDark ? Colors.white60 : Colors.black54,
      ),
    );
  }
}
