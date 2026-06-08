import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/project_entity.dart';
import '../../domain/entities/project_details_entity.dart';

class ProjectsState {
  final AsyncValue<List<ProjectEntity>> projects;
  final AsyncValue<ProjectDetailsEntity> projectDetails;

  const ProjectsState({
    this.projects = const AsyncValue.loading(),
    this.projectDetails = const AsyncValue.loading(),
  });

  ProjectsState copyWith({
    AsyncValue<List<ProjectEntity>>? projects,
    AsyncValue<ProjectDetailsEntity>? projectDetails,
  }) {
    return ProjectsState(
      projects: projects ?? this.projects,
      projectDetails: projectDetails ?? this.projectDetails,
    );
  }
}
