import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/deadline_entity.dart';

part 'deadline_dto.freezed.dart';
part 'deadline_dto.g.dart';

@freezed
abstract class DeadlineDto with _$DeadlineDto {
  const factory DeadlineDto({
    required int daysOverdue,
    required String taskName,
    required String projectName,
  }) = _DeadlineDto;

  const DeadlineDto._();

  factory DeadlineDto.fromJson(Map<String, dynamic> json) =>
      _$DeadlineDtoFromJson(json);

  DeadlineEntity toEntity() {
    return DeadlineEntity(
      daysOverdue: daysOverdue,
      taskName: taskName,
      projectName: projectName,
    );
  }

  factory DeadlineDto.fromEntity(DeadlineEntity entity) {
    return DeadlineDto(
      daysOverdue: entity.daysOverdue,
      taskName: entity.taskName,
      projectName: entity.projectName,
    );
  }
}
