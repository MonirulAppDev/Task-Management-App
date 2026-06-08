import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/dashboard_stats_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetDashboardStatsUseCase implements UseCase<ApiResult<DashboardStatsEntity>, NoParams> {
  final DashboardRepository _repository;

  GetDashboardStatsUseCase(this._repository);

  @override
  Future<ApiResult<DashboardStatsEntity>> call(NoParams params) async {
    return await _repository.getDashboardStats();
  }
}
