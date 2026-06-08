import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/current_task_entity.dart';
import '../repositories/my_work_repository.dart';

@lazySingleton
class GetCurrentTasksUseCase
    implements UseCase<ApiResult<List<CurrentTaskEntity>>, NoParams> {
  final MyWorkRepository _repository;

  GetCurrentTasksUseCase(this._repository);

  @override
  Future<ApiResult<List<CurrentTaskEntity>>> call(NoParams params) async {
    return await _repository.getCurrentTasks();
  }
}
