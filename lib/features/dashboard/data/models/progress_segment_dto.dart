import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/progress_segment_entity.dart';

part 'progress_segment_dto.freezed.dart';
part 'progress_segment_dto.g.dart';

@freezed
abstract class ProgressSegmentDto with _$ProgressSegmentDto {
  const factory ProgressSegmentDto({
    required double percentage,
    required String colorHex,
  }) = _ProgressSegmentDto;

  const ProgressSegmentDto._();

  factory ProgressSegmentDto.fromJson(Map<String, dynamic> json) =>
      _$ProgressSegmentDtoFromJson(json);

  factory ProgressSegmentDto.fromEntity(ProgressSegmentEntity entity) =>
      ProgressSegmentDto(
        percentage: entity.percentage,
        colorHex: entity.colorHex,
      );

  ProgressSegmentEntity toEntity() => ProgressSegmentEntity(
        percentage: percentage,
        colorHex: colorHex,
      );
}
