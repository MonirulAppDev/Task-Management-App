import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/completed_task_entity.dart';

part 'completed_task_dto.freezed.dart';
part 'completed_task_dto.g.dart';

@freezed
abstract class CompletedTaskDto with _$CompletedTaskDto {
  const factory CompletedTaskDto({
    required String title,
    required String subtitle,
    required String date,
  }) = _CompletedTaskDto;

  const CompletedTaskDto._();

  factory CompletedTaskDto.fromJson(Map<String, dynamic> json) =>
      _$CompletedTaskDtoFromJson(json);

  CompletedTaskEntity toEntity() {
    return CompletedTaskEntity(
      title: title,
      subtitle: subtitle,
      date: date,
    );
  }

  factory CompletedTaskDto.fromEntity(CompletedTaskEntity entity) {
    return CompletedTaskDto(
      title: entity.title,
      subtitle: entity.subtitle,
      date: entity.date,
    );
  }
}
