import '../../../../core/network/api_result.dart';
import '../entities/profile_summary_entity.dart';
import '../entities/work_stats_entity.dart';
import '../entities/current_task_entity.dart';
import '../entities/completed_task_entity.dart';
import '../entities/activity_timeline_entity.dart';

abstract class MyWorkRepository {
  Future<ApiResult<ProfileSummaryEntity>> getProfileSummary();
  Future<ApiResult<WorkStatsEntity>> getWorkStats();
  Future<ApiResult<List<CurrentTaskEntity>>> getCurrentTasks();
  Future<ApiResult<List<CompletedTaskEntity>>> getCompletedTasks();
  Future<ApiResult<List<ActivityTimelineEntity>>> getActivityTimeline();
}
