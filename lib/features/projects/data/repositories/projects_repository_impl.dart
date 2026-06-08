import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../domain/entities/project_details_entity.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/repositories/projects_repository.dart';
import '../models/project_details_dto.dart';
import '../sources/projects_local_datasource.dart';

@LazySingleton(as: ProjectsRepository)
class ProjectsRepositoryImpl implements ProjectsRepository {
  final ProjectsLocalDataSource _localDataSource;

  ProjectsRepositoryImpl(this._localDataSource);

  @override
  Future<ApiResult<List<ProjectEntity>>> getProjects() async {
    try {
      final dtos = await _localDataSource.getProjects();
      final entities = dtos.map((dto) => dto.toEntity()).toList();
      return ApiResult.success(entities);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<ProjectDetailsEntity>> getProjectDetails(String id) async {
    try {
      final dto = await _localDataSource.getProjectDetails(id);
      return ApiResult.success(dto.toEntity());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<void>> updateProjectDetails(
    ProjectDetailsEntity project,
  ) async {
    try {
      final dto = ProjectDetailsDto.fromEntity(project);
      await _localDataSource.updateProjectDetails(dto);
      return ApiResult.success(null);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }
}
