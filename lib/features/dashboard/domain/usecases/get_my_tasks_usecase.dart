import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/task_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetMyTasksUseCase implements UseCase<ApiResult<List<TaskEntity>>, NoParams> {
  final DashboardRepository _repository;

  GetMyTasksUseCase(this._repository);

  @override
  Future<ApiResult<List<TaskEntity>>> call(NoParams params) async {
    return await _repository.getMyTasks();
  }
}
