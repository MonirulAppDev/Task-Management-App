import 'package:flutter/material.dart';
import '../../../../../core/extensions/context_extensions.dart';
import '../../../domain/models/kanban_task_model.dart';
import 'edit_task_label.dart';
import 'edit_task_text_field.dart';
import 'edit_task_dropdown.dart';

class EditTaskDialog extends StatefulWidget {
  final KanbanTaskModel task;

  const EditTaskDialog({super.key, required this.task});

  @override
  State<EditTaskDialog> createState() => _EditTaskDialogState();
}

class _EditTaskDialogState extends State<EditTaskDialog> {
  late TextEditingController _titleController;
  late TextEditingController _descController;
  late TextEditingController _estHoursController;
  late TextEditingController _assigneeController;
  late String _status;
  late KanbanPriority _priority;
  late List<KanbanTag> _tags;
  String? _dueDate;

  @override
  void initState() {
    super.initState();
    _titleController = TextEditingController(text: widget.task.title);
    _descController = TextEditingController(text: widget.task.subtitle);
    _estHoursController = TextEditingController(text: '0');
    _assigneeController = TextEditingController(
      text: _getAssigneeName(widget.task.assigneeInitials),
    );
    _status = widget.task.status;
    _priority = widget.task.priority;
    _tags = List.from(widget.task.tags);
    _dueDate = widget.task.date;
  }

  @override
  void dispose() {
    _titleController.dispose();
    _descController.dispose();
    _estHoursController.dispose();
    _assigneeController.dispose();
    super.dispose();
  }

  String _getAssigneeName(String initials) {
    if (initials == 'KH') return 'Kamrul Hasan';
    if (initials == 'AH') return 'Arif Hossain';
    if (initials == 'RA') return 'Rafiq Ahmed';
    if (initials == 'TC') return 'Tarik Chowdhury';
    if (initials == 'FK') return 'Fahim Kabir';
    return 'Unknown';
  }

  String _getAssigneeInitials(String name) {
    if (name == 'Kamrul Hasan') return 'KH';
    if (name == 'Arif Hossain') return 'AH';
    if (name == 'Rafiq Ahmed') return 'RA';
    if (name == 'Tarik Chowdhury') return 'TC';
    if (name == 'Fahim Kabir') return 'FK';
    return name.isNotEmpty ? name.substring(0, 2).toUpperCase() : 'UN';
  }

  @override
  Widget build(BuildContext context) {
    final isDark = context.isDarkMode;
    final backgroundColor = isDark ? const Color(0xFF1E272E) : Colors.white;
    final textColor = isDark ? Colors.white : const Color(0xFF2D3436);

    return Dialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      backgroundColor: backgroundColor,
      child: Container(
        width: 400,
        padding: const EdgeInsets.all(24),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              // Header
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Edit Task',
                    style: TextStyle(
                      fontSize: 22,
                      fontWeight: FontWeight.bold,
                      fontFamily: 'serif',
                      color: textColor,
                    ),
                  ),
                  IconButton(
                    icon: const Icon(Icons.close, size: 20, color: Colors.grey),
                    onPressed: () => Navigator.of(context).pop(),
                  ),
                ],
              ),
              const SizedBox(height: 16),

              EditTaskLabel(text: 'Title'),
              EditTaskTextField(controller: _titleController),
              EditTaskLabel(text: 'Description'),
              EditTaskTextField(controller: _descController, maxLines: 3),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditTaskLabel(text: 'Status'),
                        EditTaskDropdown<String>(
                          value: _status,
                          items: const [
                            'Backlog',
                            'In Progress',
                            'Review',
                            'Done',
                          ],
                          labelBuilder: (String s) => s,
                          onChanged: (String? val) {
                            if (val != null) setState(() => _status = val);
                          },
                        ),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditTaskLabel(text: 'Priority'),
                        EditTaskDropdown<KanbanPriority>(
                          value: _priority,
                          items: KanbanPriority.values,
                          labelBuilder: (KanbanPriority p) =>
                              p.label.substring(0, 1).toUpperCase() +
                              p.label.substring(1).toLowerCase(),
                          onChanged: (KanbanPriority? val) {
                            if (val != null) setState(() => _priority = val);
                          },
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditTaskLabel(text: 'ASSIGNEE'),
                        EditTaskTextField(controller: _assigneeController),
                      ],
                    ),
                  ),
                  const SizedBox(width: 16),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        EditTaskLabel(text: 'DUE DATE'),
                        InkWell(
                          onTap: () async {
                            final date = await showDatePicker(
                              context: context,
                              initialDate: DateTime.now(),
                              firstDate: DateTime(2020),
                              lastDate: DateTime(2030),
                            );
                            if (date != null) {
                              setState(() {
                                _dueDate =
                                    '${date.month}/${date.day}/${date.year}';
                              });
                            }
                          },
                          child: Container(
                            padding: const EdgeInsets.symmetric(
                              horizontal: 16,
                              vertical: 12,
                            ),
                            decoration: BoxDecoration(
                              border: Border.all(
                                color: isDark
                                    ? Colors.white24
                                    : Colors.grey[200]!,
                              ),
                              borderRadius: BorderRadius.circular(8),
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.spaceBetween,
                              children: [
                                Text(
                                  _dueDate ?? 'mm/dd/yyyy',
                                  style: TextStyle(
                                    fontSize: 13,
                                    color: _dueDate != null
                                        ? (isDark
                                              ? Colors.white
                                              : Colors.black87)
                                        : Colors.grey,
                                  ),
                                ),
                                Icon(
                                  Icons.calendar_today_outlined,
                                  size: 16,
                                  color: isDark
                                      ? Colors.white54
                                      : Colors.black45,
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),

              EditTaskLabel(text: 'EST. HOURS'),
              EditTaskTextField(controller: _estHoursController),

              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  EditTaskLabel(text: 'DISCIPLINE TAGS'),
                  IconButton(
                    icon: Icon(
                      Icons.add,
                      size: 18,
                      color: isDark ? Colors.white70 : const Color(0xFF059669),
                    ),
                    onPressed: () {
                      // Add tag logic
                    },
                    padding: EdgeInsets.zero,
                    constraints: const BoxConstraints(),
                  ),
                ],
              ),
              const SizedBox(height: 8),
              Wrap(
                spacing: 8,
                runSpacing: 8,
                children: _tags.map((tag) {
                  return Container(
                    padding: const EdgeInsets.symmetric(
                      horizontal: 8,
                      vertical: 4,
                    ),
                    decoration: BoxDecoration(
                      color: tag.backgroundColor,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text(
                          tag.label.toLowerCase(),
                          style: TextStyle(
                            fontSize: 10,
                            fontWeight: FontWeight.bold,
                            color: tag.color,
                          ),
                        ),
                        const SizedBox(width: 4),
                        InkWell(
                          onTap: () {
                            setState(() {
                              _tags.remove(tag);
                            });
                          },
                          child: Icon(Icons.close, size: 12, color: tag.color),
                        ),
                      ],
                    ),
                  );
                }).toList(),
              ),

              const SizedBox(height: 32),
              Row(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  TextButton(
                    onPressed: () => Navigator.of(context).pop(),
                    style: TextButton.styleFrom(
                      foregroundColor: Colors.grey[600],
                    ),
                    child: const Text('Cancel'),
                  ),
                  const SizedBox(width: 12),
                  ElevatedButton(
                    onPressed: () {
                      final updatedTask = widget.task.copyWith(
                        title: _titleController.text,
                        subtitle: _descController.text,
                        status: _status,
                        priority: _priority,
                        assigneeInitials: _getAssigneeInitials(_assigneeController.text),
                        tags: _tags,
                      );
                      Navigator.of(context).pop(updatedTask);
                    },
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF059669),
                      foregroundColor: Colors.white,
                      elevation: 0,
                      minimumSize: Size.zero,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(8),
                      ),
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                    ),
                    child: const Text(
                      'Save Changes',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
