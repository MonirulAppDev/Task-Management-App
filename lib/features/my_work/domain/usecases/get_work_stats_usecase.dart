import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/work_stats_entity.dart';
import '../repositories/my_work_repository.dart';

@lazySingleton
class GetWorkStatsUseCase
    implements UseCase<ApiResult<WorkStatsEntity>, NoParams> {
  final MyWorkRepository _repository;

  GetWorkStatsUseCase(this._repository);

  @override
  Future<ApiResult<WorkStatsEntity>> call(NoParams params) async {
    return await _repository.getWorkStats();
  }
}
