import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/completed_task_entity.dart';
import '../repositories/my_work_repository.dart';

@lazySingleton
class GetCompletedTasksUseCase
    implements UseCase<ApiResult<List<CompletedTaskEntity>>, NoParams> {
  final MyWorkRepository _repository;

  GetCompletedTasksUseCase(this._repository);

  @override
  Future<ApiResult<List<CompletedTaskEntity>>> call(NoParams params) async {
    return await _repository.getCompletedTasks();
  }
}
