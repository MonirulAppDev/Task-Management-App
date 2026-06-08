import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/project_details_entity.dart';
import '../repositories/projects_repository.dart';

@lazySingleton
class GetProjectDetailsUseCase
    implements UseCase<ApiResult<ProjectDetailsEntity>, String> {
  final ProjectsRepository _repository;

  GetProjectDetailsUseCase(this._repository);

  @override
  Future<ApiResult<ProjectDetailsEntity>> call(String params) async {
    return await _repository.getProjectDetails(params);
  }
}
