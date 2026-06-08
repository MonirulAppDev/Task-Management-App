import '../../../../core/network/api_result.dart';
import '../entities/activity_entity.dart';
import '../entities/deadline_entity.dart';
import '../entities/dashboard_stats_entity.dart';
import '../entities/discipline_entity.dart';
import '../entities/project_entity.dart';
import '../entities/task_distribution_entity.dart';
import '../entities/task_entity.dart';

abstract class DashboardRepository {
  Future<ApiResult<DashboardStatsEntity>> getDashboardStats();
  Future<ApiResult<List<TaskEntity>>> getMyTasks();
  Future<ApiResult<List<ProjectEntity>>> getMyProjects();
  Future<ApiResult<TaskDistributionEntity>> getTaskDistribution();
  Future<ApiResult<List<DisciplineEntity>>> getDisciplines();
  Future<ApiResult<List<ActivityEntity>>> getActivities();
  Future<ApiResult<List<DeadlineEntity>>> getDeadlines();
}
