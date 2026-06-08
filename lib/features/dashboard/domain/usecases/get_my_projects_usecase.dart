import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetMyProjectsUseCase
    implements UseCase<ApiResult<List<ProjectEntity>>, NoParams> {
  final DashboardRepository _repository;

  GetMyProjectsUseCase(this._repository);

  @override
  Future<ApiResult<List<ProjectEntity>>> call(NoParams params) async {
    return await _repository.getMyProjects();
  }
}
