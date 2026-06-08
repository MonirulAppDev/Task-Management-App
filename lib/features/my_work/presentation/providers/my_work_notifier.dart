import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_profile_summary_usecase.dart';
import '../../domain/usecases/get_work_stats_usecase.dart';
import '../../domain/usecases/get_current_tasks_usecase.dart';
import '../../domain/usecases/get_completed_tasks_usecase.dart';
import '../../domain/usecases/get_activity_timeline_usecase.dart';
import 'my_work_state.dart';

part 'my_work_notifier.g.dart';

@riverpod
class MyWorkNotifier extends _$MyWorkNotifier {
  late final GetProfileSummaryUseCase _getProfileSummaryUseCase;
  late final GetWorkStatsUseCase _getWorkStatsUseCase;
  late final GetCurrentTasksUseCase _getCurrentTasksUseCase;
  late final GetCompletedTasksUseCase _getCompletedTasksUseCase;
  late final GetActivityTimelineUseCase _getActivityTimelineUseCase;

  @override
  MyWorkState build() {
    _getProfileSummaryUseCase = getIt<GetProfileSummaryUseCase>();
    _getWorkStatsUseCase = getIt<GetWorkStatsUseCase>();
    _getCurrentTasksUseCase = getIt<GetCurrentTasksUseCase>();
    _getCompletedTasksUseCase = getIt<GetCompletedTasksUseCase>();
    _getActivityTimelineUseCase = getIt<GetActivityTimelineUseCase>();
    
    Future.microtask(() {
      _loadProfileSummary();
      _loadWorkStats();
      _loadCurrentTasks();
      _loadCompletedTasks();
      _loadActivityTimeline();
    });
    
    return const MyWorkState();
  }

  Future<void> _loadProfileSummary() async {
    state = state.copyWith(profileSummary: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getProfileSummaryUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(profileSummary: result);
  }

  Future<void> _loadWorkStats() async {
    state = state.copyWith(workStats: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getWorkStatsUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(workStats: result);
  }

  Future<void> _loadCurrentTasks() async {
    state = state.copyWith(currentTasks: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getCurrentTasksUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(currentTasks: result);
  }

  Future<void> _loadCompletedTasks() async {
    state = state.copyWith(completedTasks: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getCompletedTasksUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(completedTasks: result);
  }

  Future<void> _loadActivityTimeline() async {
    state = state.copyWith(activityTimeline: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getActivityTimelineUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(activityTimeline: result);
  }
}
