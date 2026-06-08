import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';
import 'edit_task_header.dart';
import 'labeled_text_field.dart';
import 'discipline_tags_section.dart';
import 'edit_task_actions.dart';

class EditTaskDialog extends StatelessWidget {
  final String title;

  const EditTaskDialog({super.key, required this.title});

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;

    return Dialog(
      backgroundColor: isDark ? const Color(0xFF1E2422) : Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      insetPadding: const EdgeInsets.all(16),
      child: Container(
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              const EditTaskHeader(),
              const SizedBox(height: 24),
              LabeledTextField(label: 'Title', initialValue: title),
              const SizedBox(height: 16),
              const LabeledTextField(
                label: 'Description',
                hintText: 'Add details...',
                maxLines: 4,
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(
                    child: LabeledTextField(
                      label: 'Status',
                      initialValue: 'In Progress',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: LabeledTextField(
                      label: 'Priority',
                      initialValue: 'High',
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const Row(
                children: [
                  Expanded(
                    child: LabeledTextField(
                      label: 'Assignee',
                      initialValue: 'Arif Hossain',
                    ),
                  ),
                  SizedBox(width: 16),
                  Expanded(
                    child: LabeledTextField(
                      label: 'Due Date',
                      initialValue: '03/07/2026',
                      trailing: Icon(Icons.calendar_today, size: 16),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 16),
              const LabeledTextField(label: 'Est. Hours', initialValue: '0'),
              const SizedBox(height: 24),
              const DisciplineTagsSection(tags: ['structural', 'materials']),
              const SizedBox(height: 32),
              const EditTaskActions(),
            ],
          ),
        ),
      ),
    );
  }
}
