import 'package:injectable/injectable.dart';

import '../../../../core/network/api_result.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../domain/entities/activity_entity.dart';
import '../../domain/entities/deadline_entity.dart';
import '../../domain/entities/dashboard_stats_entity.dart';
import '../../domain/entities/discipline_entity.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/task_distribution_entity.dart';
import '../../domain/entities/task_entity.dart';
import '../../domain/repositories/dashboard_repository.dart';
import '../sources/dashboard_local_datasource.dart';

@LazySingleton(as: DashboardRepository)
class DashboardRepositoryImpl implements DashboardRepository {
  final DashboardLocalDataSource _localDataSource;

  DashboardRepositoryImpl(this._localDataSource);

  @override
  Future<ApiResult<DashboardStatsEntity>> getDashboardStats() async {
    try {
      final statsDto = await _localDataSource.getDashboardStats();
      return ApiResult.success(statsDto.toEntity());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<TaskDistributionEntity>> getTaskDistribution() async {
    try {
      final dto = await _localDataSource.getTaskDistribution();
      return ApiResult.success(dto.toEntity());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<TaskEntity>>> getMyTasks() async {
    try {
      final tasksDtoList = await _localDataSource.getMyTasks();
      final tasksEntityList = tasksDtoList.map((e) => e.toEntity()).toList();
      return ApiResult.success(tasksEntityList);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<ProjectEntity>>> getMyProjects() async {
    try {
      final projectsDtoList = await _localDataSource.getMyProjects();
      final projectsEntityList =
          projectsDtoList.map((e) => e.toEntity()).toList();
      return ApiResult.success(projectsEntityList);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<DisciplineEntity>>> getDisciplines() async {
    try {
      final dtoList = await _localDataSource.getDisciplines();
      return ApiResult.success(dtoList.map((dto) => dto.toEntity()).toList());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<ActivityEntity>>> getActivities() async {
    try {
      final dtoList = await _localDataSource.getActivities();
      return ApiResult.success(dtoList.map((dto) => dto.toEntity()).toList());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<DeadlineEntity>>> getDeadlines() async {
    try {
      final dtoList = await _localDataSource.getDeadlines();
      return ApiResult.success(dtoList.map((dto) => dto.toEntity()).toList());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }
}
