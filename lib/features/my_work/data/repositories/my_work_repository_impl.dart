import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../domain/entities/profile_summary_entity.dart';
import '../../domain/entities/work_stats_entity.dart';
import '../../domain/entities/current_task_entity.dart';
import '../../domain/entities/completed_task_entity.dart';
import '../../domain/entities/activity_timeline_entity.dart';
import '../../domain/repositories/my_work_repository.dart';
import '../sources/my_work_local_datasource.dart';

@LazySingleton(as: MyWorkRepository)
class MyWorkRepositoryImpl implements MyWorkRepository {
  final MyWorkLocalDataSource _localDataSource;

  MyWorkRepositoryImpl(this._localDataSource);

  @override
  Future<ApiResult<ProfileSummaryEntity>> getProfileSummary() async {
    try {
      final dto = await _localDataSource.getProfileSummary();
      return ApiResult.success(dto.toEntity());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<WorkStatsEntity>> getWorkStats() async {
    try {
      final dto = await _localDataSource.getWorkStats();
      return ApiResult.success(dto.toEntity());
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<CurrentTaskEntity>>> getCurrentTasks() async {
    try {
      final dtos = await _localDataSource.getCurrentTasks();
      final entities = dtos.map((dto) => dto.toEntity()).toList();
      return ApiResult.success(entities);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<CompletedTaskEntity>>> getCompletedTasks() async {
    try {
      final dtos = await _localDataSource.getCompletedTasks();
      final entities = dtos.map((dto) => dto.toEntity()).toList();
      return ApiResult.success(entities);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<ApiResult<List<ActivityTimelineEntity>>> getActivityTimeline() async {
    try {
      final dtos = await _localDataSource.getActivityTimeline();
      final entities = dtos.map((dto) => dto.toEntity()).toList();
      return ApiResult.success(entities);
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }
}
