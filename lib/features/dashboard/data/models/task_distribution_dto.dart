import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/task_distribution_entity.dart';

part 'task_distribution_dto.freezed.dart';
part 'task_distribution_dto.g.dart';

@freezed
abstract class TaskDistributionDto with _$TaskDistributionDto {
  const factory TaskDistributionDto({
    required int completed,
    required int inProgress,
    required int inReview,
    required int backlog,
  }) = _TaskDistributionDto;

  const TaskDistributionDto._();

  factory TaskDistributionDto.fromJson(Map<String, dynamic> json) =>
      _$TaskDistributionDtoFromJson(json);

  factory TaskDistributionDto.fromEntity(TaskDistributionEntity entity) =>
      TaskDistributionDto(
        completed: entity.completed,
        inProgress: entity.inProgress,
        inReview: entity.inReview,
        backlog: entity.backlog,
      );

  TaskDistributionEntity toEntity() => TaskDistributionEntity(
        completed: completed,
        inProgress: inProgress,
        inReview: inReview,
        backlog: backlog,
      );
}
