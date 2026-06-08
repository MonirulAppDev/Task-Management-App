import 'dart:io';
import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/project_dto.dart';
import '../models/project_details_dto.dart';

abstract class ProjectsLocalDataSource {
  Future<List<ProjectDto>> getProjects();
  Future<ProjectDetailsDto> getProjectDetails(String id);
  Future<void> updateProjectDetails(ProjectDetailsDto project);
}

@LazySingleton(as: ProjectsLocalDataSource)
class ProjectsLocalDataSourceImpl implements ProjectsLocalDataSource {
  @override
  Future<List<ProjectDto>> getProjects() async {
    final jsonString =
        await rootBundle.loadString('assets/json/projects.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => ProjectDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<ProjectDetailsDto> getProjectDetails(String id) async {
    final jsonString =
        await rootBundle.loadString('assets/json/project_details.json');
    final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
    return ProjectDetailsDto.fromJson(jsonData);
  }

  @override
  Future<void> updateProjectDetails(ProjectDetailsDto project) async {
    final file = File('assets/json/project_details.json');
    const encoder = JsonEncoder.withIndent('  ');
    final jsonString = encoder.convert(project.toJson());
    await file.writeAsString(jsonString);
  }
}
