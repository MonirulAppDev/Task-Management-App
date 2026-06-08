import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task_distribution_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetTaskDistributionUseCase
    implements UseCase<ApiResult<TaskDistributionEntity>, NoParams> {
  final DashboardRepository _repository;

  GetTaskDistributionUseCase(this._repository);

  @override
  Future<ApiResult<TaskDistributionEntity>> call(NoParams params) async {
    return await _repository.getTaskDistribution();
  }
}
