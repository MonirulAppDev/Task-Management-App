import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'project_tabs.dart';
import 'project_empty_state.dart';
import 'project_members_list.dart';
import '../../../domain/models/kanban_task_model.dart';
import '../../../domain/entities/project_details_entity.dart';
import 'project_board_column_builder.dart';
import '../../providers/projects_notifier.dart';

class ProjectBoardSection extends ConsumerStatefulWidget {
  final List<KanbanTaskEntity> tasks;

  const ProjectBoardSection({
    super.key,
    required this.tasks,
  });

  @override
  ConsumerState<ProjectBoardSection> createState() => _ProjectBoardSectionState();
}

class _ProjectBoardSectionState extends ConsumerState<ProjectBoardSection> {
  late List<KanbanTaskModel> _tasks;

  @override
  void initState() {
    super.initState();
    _initTasks();
  }

  @override
  void didUpdateWidget(covariant ProjectBoardSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.tasks != widget.tasks) {
      _initTasks();
    }
  }

  void _initTasks() {
    _tasks = widget.tasks.map((taskEntity) {
      return KanbanTaskModel(
        id: taskEntity.id,
        title: taskEntity.title,
        subtitle: taskEntity.subtitle,
        tags: taskEntity.tags.map((tagEntity) {
          return KanbanTag(
            label: tagEntity.label,
            color: _getColor(tagEntity.color),
            backgroundColor: _getColor(tagEntity.backgroundColor),
          );
        }).toList(),
        priority: _getPriority(taskEntity.priority),
        date: taskEntity.date,
        assigneeInitials: taskEntity.assigneeInitials,
        assigneeColor: _getColor(taskEntity.assigneeColor),
        status: taskEntity.status,
      );
    }).toList();
  }

  Color _getColor(String hexColor) {
    hexColor = hexColor.toUpperCase().replaceAll('#', '');
    if (hexColor.length == 6) {
      hexColor = 'FF$hexColor';
    }
    return Color(int.parse(hexColor, radix: 16));
  }

  KanbanPriority _getPriority(String priorityStr) {
    switch (priorityStr.toLowerCase()) {
      case 'low':
        return KanbanPriority.low;
      case 'medium':
        return KanbanPriority.medium;
      case 'high':
      default:
        return KanbanPriority.high;
    }
  }

  final ScrollController _scrollController = ScrollController();
  Timer? _horizontalScrollTimer;
  Timer? _verticalScrollTimer;

  @override
  void dispose() {
    _scrollController.dispose();
    _horizontalScrollTimer?.cancel();
    _verticalScrollTimer?.cancel();
    super.dispose();
  }

  ScrollPosition? get _verticalScrollPosition {
    ScrollPosition? position;
    context.visitAncestorElements((element) {
      if (element.widget is Scrollable) {
        final scrollable = element.widget as Scrollable;
        if (scrollable.axisDirection == AxisDirection.down ||
            scrollable.axisDirection == AxisDirection.up) {
          final state = element as ScrollableState;
          position = state.position;
          return false;
        }
      }
      return true;
    });
    return position;
  }

  void _startHorizontalAutoScroll(bool scrollRight) {
    _horizontalScrollTimer?.cancel();
    _horizontalScrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      if (!_scrollController.hasClients) return;
      final offset = _scrollController.offset;
      final maxScroll = _scrollController.position.maxScrollExtent;
      if (scrollRight && offset < maxScroll) {
        _scrollController.jumpTo((offset + 5.0).clamp(0.0, maxScroll));
      } else if (!scrollRight && offset > 0) {
        _scrollController.jumpTo((offset - 5.0).clamp(0.0, maxScroll));
      }
    });
  }

  void _startVerticalAutoScroll(bool scrollDown) {
    _verticalScrollTimer?.cancel();
    _verticalScrollTimer = Timer.periodic(const Duration(milliseconds: 16), (timer) {
      final position = _verticalScrollPosition;
      if (position == null) return;
      final offset = position.pixels;
      final maxScroll = position.maxScrollExtent;
      if (scrollDown && offset < maxScroll) {
        position.jumpTo((offset + 5.0).clamp(0.0, maxScroll));
      } else if (!scrollDown && offset > 0) {
        position.jumpTo((offset - 5.0).clamp(0.0, maxScroll));
      }
    });
  }

  void _onDragUpdate(DragUpdateDetails details) {
    final RenderBox? box = context.findRenderObject() as RenderBox?;
    if (box == null) return;

    final localPosition = box.globalToLocal(details.globalPosition);

    // Horizontal scroll zones
    const scrollZoneWidth = 100.0;
    if (localPosition.dx < scrollZoneWidth) {
      _startHorizontalAutoScroll(false);
    } else if (localPosition.dx > box.size.width - scrollZoneWidth) {
      _startHorizontalAutoScroll(true);
    } else {
      _horizontalScrollTimer?.cancel();
    }

    // Vertical scroll zones
    // Get the global position to check against screen edges
    final mediaQuery = MediaQuery.of(context);
    final globalY = details.globalPosition.dy;
    const verticalScrollZone = 150.0; // Taller zone for vertical scrolling
    
    if (globalY < verticalScrollZone + mediaQuery.padding.top) {
      _startVerticalAutoScroll(false); // Scroll up
    } else if (globalY > mediaQuery.size.height - verticalScrollZone - mediaQuery.padding.bottom) {
      _startVerticalAutoScroll(true); // Scroll down
    } else {
      _verticalScrollTimer?.cancel();
    }
  }

  void _onDragEnd() {
    _horizontalScrollTimer?.cancel();
    _verticalScrollTimer?.cancel();
  }

  void _onTaskDropped(KanbanTaskModel task, String newStatus) {
    if (task.status == newStatus) return;

    final updatedTask = task.copyWith(status: newStatus);

    setState(() {
      final index = _tasks.indexWhere((t) => t.id == task.id);
      if (index != -1) {
        _tasks[index] = updatedTask;
      }
    });

    ref.read(projectsProvider.notifier).updateTask(updatedTask.toEntity());
  }

  int _selectedTabIndex = 0;

  @override
  Widget build(BuildContext context) {
    Widget content;
    if (_selectedTabIndex == 0) {
      content = SingleChildScrollView(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        clipBehavior: Clip.none, // Allow shadows to overflow
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            ProjectBoardColumnBuilder(
              status: 'Backlog',
              tasks: _tasks,
              onTaskDropped: (task) => _onTaskDropped(task, 'Backlog'),
              onDragUpdate: _onDragUpdate,
              onDragEnd: _onDragEnd,
            ),
            ProjectBoardColumnBuilder(
              status: 'In Progress',
              tasks: _tasks,
              onTaskDropped: (task) => _onTaskDropped(task, 'In Progress'),
              onDragUpdate: _onDragUpdate,
              onDragEnd: _onDragEnd,
            ),
            ProjectBoardColumnBuilder(
              status: 'Review',
              tasks: _tasks,
              onTaskDropped: (task) => _onTaskDropped(task, 'Review'),
              onDragUpdate: _onDragUpdate,
              onDragEnd: _onDragEnd,
            ),
            ProjectBoardColumnBuilder(
              status: 'Done',
              tasks: _tasks,
              onTaskDropped: (task) => _onTaskDropped(task, 'Done'),
              onDragUpdate: _onDragUpdate,
              onDragEnd: _onDragEnd,
            ),
          ],
        ),
      );
    } else if (_selectedTabIndex == 1) {
      content = const ProjectEmptyState(
        icon: Icons.dashboard_outlined,
        title: 'Project dashboard coming soon',
        subtitle: 'Charts and analytics for this project will appear here.',
      );
    } else {
      content = const ProjectMembersList();
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 16),
        ProjectTabs(
          selectedIndex: _selectedTabIndex,
          onChanged: (index) {
            setState(() {
              _selectedTabIndex = index;
            });
          },
        ),
        const SizedBox(height: 24),
        content,
        const SizedBox(height: 24),
      ],
    );
  }

}
