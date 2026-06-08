import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/discipline_entity.dart';

part 'discipline_dto.freezed.dart';
part 'discipline_dto.g.dart';

@freezed
abstract class DisciplineDto with _$DisciplineDto {
  const factory DisciplineDto({
    required String name,
    required int count,
    required String colorHex,
  }) = _DisciplineDto;

  const DisciplineDto._();

  factory DisciplineDto.fromJson(Map<String, dynamic> json) =>
      _$DisciplineDtoFromJson(json);

  factory DisciplineDto.fromEntity(DisciplineEntity entity) => DisciplineDto(
        name: entity.name,
        count: entity.count,
        colorHex: entity.colorHex,
      );

  DisciplineEntity toEntity() => DisciplineEntity(
        name: name,
        count: count,
        colorHex: colorHex,
      );
}
