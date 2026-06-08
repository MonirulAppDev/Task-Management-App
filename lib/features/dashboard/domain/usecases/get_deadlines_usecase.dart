import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/deadline_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';

@lazySingleton
class GetDeadlinesUseCase implements UseCase<ApiResult<List<DeadlineEntity>>, NoParams> {
  final DashboardRepository _repository;

  GetDeadlinesUseCase(this._repository);

  @override
  Future<ApiResult<List<DeadlineEntity>>> call(NoParams params) async {
    return await _repository.getDeadlines();
  }
}
