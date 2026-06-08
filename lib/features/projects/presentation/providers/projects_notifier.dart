import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../../../core/di/injection_container.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/project_details_entity.dart';
import '../../domain/usecases/get_project_details_usecase.dart';
import '../../domain/usecases/get_projects_usecase.dart';
import '../../domain/usecases/update_project_details_usecase.dart';
import 'projects_state.dart';

part 'projects_notifier.g.dart';

@riverpod
class ProjectsNotifier extends _$ProjectsNotifier {
  late final GetProjectsUseCase _getProjectsUseCase;
  late final GetProjectDetailsUseCase _getProjectDetailsUseCase;

  @override
  ProjectsState build() {
    _getProjectsUseCase = getIt<GetProjectsUseCase>();
    _getProjectDetailsUseCase = getIt<GetProjectDetailsUseCase>();

    Future.microtask(() {
      _loadProjects();
    });

    return const ProjectsState();
  }

  Future<void> _loadProjects() async {
    state = state.copyWith(projects: const AsyncValue.loading());

    final result = await AsyncValue.guard(() async {
      final value = await _getProjectsUseCase(const NoParams());
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });

    state = state.copyWith(projects: result);
  }

  Future<void> loadProjectDetails(String id) async {
    state = state.copyWith(projectDetails: const AsyncValue.loading());

    final result = await AsyncValue.guard(() async {
      final value = await _getProjectDetailsUseCase(id);
      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });

    state = state.copyWith(projectDetails: result);
  }

  Future<void> updateTask(KanbanTaskEntity updatedTask) async {
    final currentDetails = state.projectDetails.value;
    if (currentDetails == null) return;

    // Replace the old task with the updated task
    final List<KanbanTaskEntity> updatedTasks = [];
    for (final task in currentDetails.tasks) {
      if (task.id == updatedTask.id) {
        updatedTasks.add(updatedTask);
      } else {
        updatedTasks.add(task);
      }
    }

    // Create the updated project details
    final updatedProjectDetails = currentDetails.copyWith(tasks: updatedTasks);

    // Optimistically update the UI
    state = state.copyWith(
      projectDetails: AsyncValue.data(updatedProjectDetails),
    );

    // Save changes using the UseCase
    final updateUseCase = getIt<UpdateProjectDetailsUseCase>();
    final result = await updateUseCase(updatedProjectDetails);

    result.when(
      success: (_) {
        // Success
      },
      failure: (error) {
        // Revert on failure
        state = state.copyWith(projectDetails: AsyncValue.data(currentDetails));
      },
    );
  }
}
