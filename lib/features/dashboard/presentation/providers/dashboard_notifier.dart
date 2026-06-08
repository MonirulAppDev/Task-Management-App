import 'package:intl/intl.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/usecases/get_activities_usecase.dart';
import '../../domain/usecases/get_deadlines_usecase.dart';
import '../../domain/usecases/get_dashboard_stats_usecase.dart';
import '../../domain/usecases/get_disciplines_usecase.dart';
import '../../domain/usecases/get_my_projects_usecase.dart';
import '../../domain/usecases/get_my_tasks_usecase.dart';
import '../../domain/usecases/get_task_distribution_usecase.dart';
import 'dashboard_state.dart';

part 'dashboard_notifier.g.dart';

@riverpod
class DashboardNotifier extends _$DashboardNotifier {
  late final GetDashboardStatsUseCase _getDashboardStatsUseCase;
  late final GetMyTasksUseCase _getMyTasksUseCase;
  late final GetMyProjectsUseCase _getMyProjectsUseCase;
  late final GetTaskDistributionUseCase _getTaskDistributionUseCase;
  late final GetDisciplinesUseCase _getDisciplinesUseCase;
  late final GetActivitiesUseCase _getActivitiesUseCase;
  late final GetDeadlinesUseCase _getDeadlinesUseCase;

  @override
  DashboardState build() {
    _getDashboardStatsUseCase = getIt<GetDashboardStatsUseCase>();
    _getMyTasksUseCase = getIt<GetMyTasksUseCase>();
    _getMyProjectsUseCase = getIt<GetMyProjectsUseCase>();
    _getTaskDistributionUseCase = getIt<GetTaskDistributionUseCase>();
    _getDisciplinesUseCase = getIt<GetDisciplinesUseCase>();
    _getActivitiesUseCase = getIt<GetActivitiesUseCase>();
    _getDeadlinesUseCase = getIt<GetDeadlinesUseCase>();
    final dateTime = _getCurrentDateTime();
    
    // Defer the fetch so it doesn't block the initial synchronous build return
    Future.microtask(() {
      _loadStats();
      _loadMyTasks();
      _loadMyProjects();
      _loadTaskDistribution();
      _loadDisciplines();
      _loadActivities();
      _loadDeadlines();
    });
    
    return DashboardState(currentDateTime: dateTime);
  }

  Future<void> _loadStats() async {
    state = state.copyWith(stats: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getDashboardStatsUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(stats: result);
  }

  Future<void> _loadMyTasks() async {
    state = state.copyWith(tasks: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getMyTasksUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(tasks: result);
  }

  Future<void> _loadMyProjects() async {
    state = state.copyWith(projects: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getMyProjectsUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(projects: result);
  }

  Future<void> _loadTaskDistribution() async {
    state = state.copyWith(taskDistribution: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getTaskDistributionUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(taskDistribution: result);
  }

  Future<void> _loadDisciplines() async {
    state = state.copyWith(disciplines: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getDisciplinesUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(disciplines: result);
  }

  Future<void> _loadActivities() async {
    state = state.copyWith(activities: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getActivitiesUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(activities: result);
  }

  Future<void> _loadDeadlines() async {
    state = state.copyWith(deadlines: const AsyncValue.loading());
    
    final result = await AsyncValue.guard(() async {
      final value = await _getDeadlinesUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });
    
    state = state.copyWith(deadlines: result);
  }

  String _getCurrentDateTime() {
    final now = DateTime.now();
    final currentDateTime = DateFormat('EEEE • MMM dd, yyyy').format(now);
    return currentDateTime;
  }
}
