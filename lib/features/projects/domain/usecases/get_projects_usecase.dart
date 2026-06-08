import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/project_entity.dart';
import '../repositories/projects_repository.dart';

@lazySingleton
class GetProjectsUseCase
    implements UseCase<ApiResult<List<ProjectEntity>>, NoParams> {
  final ProjectsRepository _repository;

  GetProjectsUseCase(this._repository);

  @override
  Future<ApiResult<List<ProjectEntity>>> call(NoParams params) async {
    return await _repository.getProjects();
  }
}
