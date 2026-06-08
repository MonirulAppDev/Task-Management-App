import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/project_details_entity.dart';
import '../repositories/projects_repository.dart';

@injectable
class UpdateProjectDetailsUseCase
    implements UseCase<void, ProjectDetailsEntity> {
  final ProjectsRepository _repository;

  UpdateProjectDetailsUseCase(this._repository);

  @override
  Future<ApiResult<void>> call(ProjectDetailsEntity params) {
    return _repository.updateProjectDetails(params);
  }
}
