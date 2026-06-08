import 'package:freezed_annotation/freezed_annotation.dart';
import '../../domain/entities/dashboard_stat_item_entity.dart';

part 'dashboard_stat_item_dto.freezed.dart';
part 'dashboard_stat_item_dto.g.dart';

@freezed
abstract class DashboardStatItemDto with _$DashboardStatItemDto {
  const factory DashboardStatItemDto({
    required int count,
    required String subtitle,
  }) = _DashboardStatItemDto;

  const DashboardStatItemDto._();

  factory DashboardStatItemDto.fromJson(Map<String, dynamic> json) =>
      _$DashboardStatItemDtoFromJson(json);

  factory DashboardStatItemDto.fromEntity(DashboardStatItemEntity entity) =>
      DashboardStatItemDto(
        count: entity.count,
        subtitle: entity.subtitle,
      );

  DashboardStatItemEntity toEntity() => DashboardStatItemEntity(
        count: count,
        subtitle: subtitle,
      );
}
