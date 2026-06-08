import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task_entity.dart';

part 'task_dto.freezed.dart';
part 'task_dto.g.dart';

@freezed
abstract class TaskDto with _$TaskDto {
  const factory TaskDto({
    required String title,
    required String subtitle,
    @Default([]) List<String> tags,
    required String status,
    required String statusColorHex,
  }) = _TaskDto;

  const TaskDto._();

  factory TaskDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDtoFromJson(json);

  factory TaskDto.fromEntity(TaskEntity entity) => TaskDto(
        title: entity.title,
        subtitle: entity.subtitle,
        tags: entity.tags,
        status: entity.status,
        statusColorHex: entity.statusColorHex,
      );

  TaskEntity toEntity() => TaskEntity(
        title: title,
        subtitle: subtitle,
        tags: tags,
        status: status,
        statusColorHex: statusColorHex,
      );
}
