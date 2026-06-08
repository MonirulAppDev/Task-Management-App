import '../../../../core/network/api_result.dart';
import '../entities/project_entity.dart';
import '../entities/project_details_entity.dart';

abstract class ProjectsRepository {
  Future<ApiResult<List<ProjectEntity>>> getProjects();
  Future<ApiResult<ProjectDetailsEntity>> getProjectDetails(String id);
  Future<ApiResult<void>> updateProjectDetails(ProjectDetailsEntity project);
}
