import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/kanban_tag_entity.dart';

part 'kanban_tag_dto.freezed.dart';
part 'kanban_tag_dto.g.dart';

@freezed
abstract class KanbanTagDto with _$KanbanTagDto {
  const factory KanbanTagDto({
    required String label,
    required String color,
    required String backgroundColor,
  }) = _KanbanTagDto;

  const KanbanTagDto._();

  factory KanbanTagDto.fromJson(Map<String, dynamic> json) =>
      _$KanbanTagDtoFromJson(json);

  factory KanbanTagDto.fromEntity(KanbanTagEntity entity) {
    return KanbanTagDto(
      label: entity.label,
      color: entity.color,
      backgroundColor: entity.backgroundColor,
    );
  }

  KanbanTagEntity toEntity() {
    return KanbanTagEntity(
      label: label,
      color: color,
      backgroundColor: backgroundColor,
    );
  }
}
