import 'package:flutter/material.dart';
import '../entities/kanban_task_entity.dart';
import '../entities/kanban_tag_entity.dart';

class KanbanTaskModel {
  final String id;
  final String title;
  final String subtitle;
  final List<KanbanTag> tags;
  final KanbanPriority priority;
  final String date;
  final String assigneeInitials;
  final Color assigneeColor;
  final String status;

  const KanbanTaskModel({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.tags,
    required this.priority,
    required this.date,
    required this.assigneeInitials,
    required this.assigneeColor,
    required this.status,
  });

  KanbanTaskModel copyWith({
    String? id,
    String? title,
    String? subtitle,
    List<KanbanTag>? tags,
    KanbanPriority? priority,
    String? date,
    String? assigneeInitials,
    Color? assigneeColor,
    String? status,
  }) {
    return KanbanTaskModel(
      id: id ?? this.id,
      title: title ?? this.title,
      subtitle: subtitle ?? this.subtitle,
      tags: tags ?? this.tags,
      priority: priority ?? this.priority,
      date: date ?? this.date,
      assigneeInitials: assigneeInitials ?? this.assigneeInitials,
      assigneeColor: assigneeColor ?? this.assigneeColor,
      status: status ?? this.status,
    );
  }

  KanbanTaskEntity toEntity() {
    return KanbanTaskEntity(
      id: id,
      title: title,
      subtitle: subtitle,
      tags: tags.map((t) => t.toEntity()).toList(),
      priority: priority.label,
      date: date,
      assigneeInitials: assigneeInitials,
      assigneeColor: '#${assigneeColor.value.toRadixString(16).padLeft(8, '0')}',
      status: status,
    );
  }
}

class KanbanTag {
  final String label;
  final Color color;
  final Color backgroundColor;

  const KanbanTag({
    required this.label,
    required this.color,
    required this.backgroundColor,
  });

  KanbanTagEntity toEntity() {
    return KanbanTagEntity(
      label: label,
      color: '#${color.value.toRadixString(16).padLeft(8, '0')}',
      backgroundColor: '#${backgroundColor.value.toRadixString(16).padLeft(8, '0')}',
    );
  }

  // Factory methods for predefined tags from the design
  static const safety = KanbanTag(
    label: 'SAFETY',
    color: Color(0xFFEF4444), // Red
    backgroundColor: Color(0xFFFEE2E2), // Very light red
  );

  static const compliance = KanbanTag(
    label: 'COMPLIANCE',
    color: Color(0xFFEF4444),
    backgroundColor: Color(0xFFFEE2E2),
  );

  static const architectural = KanbanTag(
    label: 'ARCHITECTURAL',
    color: Color(0xFFA855F7), // Purple
    backgroundColor: Color(0xFFF3E8FF),
  );

  static const structural = KanbanTag(
    label: 'STRUCTURAL',
    color: Color(0xFF3B82F6), // Blue
    backgroundColor: Color(0xFFDBEAFE),
  );

  static const mechanical = KanbanTag(
    label: 'MECHANICAL',
    color: Color(0xFFF97316), // Orange
    backgroundColor: Color(0xFFFFEDD5),
  );

  static const engineering = KanbanTag(
    label: 'ENGINEERING',
    color: Color(0xFF06B6D4), // Cyan
    backgroundColor: Color(0xFFCFFAFE),
  );

  static const materials = KanbanTag(
    label: 'MATERIALS',
    color: Color(0xFF10B981), // Emerald
    backgroundColor: Color(0xFFD1FAE5),
  );

  static const hvac = KanbanTag(
    label: 'HVAC',
    color: Color(0xFFEAB308), // Yellow
    backgroundColor: Color(0xFFFEF9C3),
  );

  static const management = KanbanTag(
    label: 'MANAGEMENT',
    color: Color(0xFF6366F1), // Indigo
    backgroundColor: Color(0xFFE0E7FF),
  );

  static const finance = KanbanTag(
    label: 'FINANCE',
    color: Color(0xFF10B981), // Emerald
    backgroundColor: Color(0xFFD1FAE5),
  );

  static const electrical = KanbanTag(
    label: 'ELECTRICAL',
    color: Color(0xFFEAB308), // Yellow
    backgroundColor: Color(0xFFFEF9C3),
  );
}

enum KanbanPriority {
  low,
  medium,
  high;

  String get label {
    switch (this) {
      case KanbanPriority.low:
        return 'LOW';
      case KanbanPriority.medium:
        return 'MEDIUM';
      case KanbanPriority.high:
        return 'HIGH';
    }
  }

  Color get color {
    switch (this) {
      case KanbanPriority.low:
        return const Color(0xFF6B7280); // Gray
      case KanbanPriority.medium:
        return const Color(0xFFF59E0B); // Amber
      case KanbanPriority.high:
        return const Color(0xFFEF4444); // Red
    }
  }
}
