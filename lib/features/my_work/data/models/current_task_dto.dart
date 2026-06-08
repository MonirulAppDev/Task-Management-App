import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/current_task_entity.dart';

part 'current_task_dto.freezed.dart';
part 'current_task_dto.g.dart';

@freezed
abstract class CurrentTaskDto with _$CurrentTaskDto {
  const factory CurrentTaskDto({
    required String title,
    required String subtitle,
    required String priority,
    required String status,
  }) = _CurrentTaskDto;

  const CurrentTaskDto._();

  factory CurrentTaskDto.fromJson(Map<String, dynamic> json) =>
      _$CurrentTaskDtoFromJson(json);

  CurrentTaskEntity toEntity() {
    return CurrentTaskEntity(
      title: title,
      subtitle: subtitle,
      priority: priority,
      status: status,
    );
  }

  factory CurrentTaskDto.fromEntity(CurrentTaskEntity entity) {
    return CurrentTaskDto(
      title: entity.title,
      subtitle: entity.subtitle,
      priority: entity.priority,
      status: entity.status,
    );
  }
}
