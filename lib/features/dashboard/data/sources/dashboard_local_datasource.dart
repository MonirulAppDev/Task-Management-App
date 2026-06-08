import 'dart:convert';

import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';

import '../models/activity_dto.dart';
import '../models/dashboard_stats_dto.dart';
import '../models/deadline_dto.dart';
import '../models/discipline_dto.dart';
import '../models/project_dto.dart';
import '../models/task_distribution_dto.dart';
import '../models/task_dto.dart';

abstract class DashboardLocalDataSource {
  Future<DashboardStatsDto> getDashboardStats();
  Future<List<TaskDto>> getMyTasks();
  Future<List<ProjectDto>> getMyProjects();
  Future<TaskDistributionDto> getTaskDistribution();
  Future<List<DisciplineDto>> getDisciplines();
  Future<List<ActivityDto>> getActivities();
  Future<List<DeadlineDto>> getDeadlines();
}

@LazySingleton(as: DashboardLocalDataSource)
class DashboardLocalDataSourceImpl implements DashboardLocalDataSource {
  @override
  Future<DashboardStatsDto> getDashboardStats() async {
    final jsonString = await rootBundle.loadString(
      'assets/json/dashboard_stats.json',
    );
    final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
    return DashboardStatsDto.fromJson(jsonData);
  }

  @override
  Future<List<TaskDto>> getMyTasks() async {
    final jsonString = await rootBundle.loadString('assets/json/my_tasks.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => TaskDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<ProjectDto>> getMyProjects() async {
    final jsonString = await rootBundle.loadString(
      'assets/json/my_projects.json',
    );
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => ProjectDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<TaskDistributionDto> getTaskDistribution() async {
    final String response = await rootBundle.loadString(
      'assets/json/task_distribution.json',
    );
    final data = await json.decode(response);
    return TaskDistributionDto.fromJson(data as Map<String, dynamic>);
  }

  @override
  Future<List<DisciplineDto>> getDisciplines() async {
    final String response = await rootBundle.loadString(
      'assets/json/disciplines.json',
    );
    final data = await json.decode(response);
    return (data as List)
        .map((json) => DisciplineDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<ActivityDto>> getActivities() async {
    final String response = await rootBundle.loadString(
      'assets/json/activities.json',
    );
    final data = await json.decode(response);
    return (data as List)
        .map((json) => ActivityDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<DeadlineDto>> getDeadlines() async {
    final String response = await rootBundle.loadString(
      'assets/json/deadlines.json',
    );
    final data = await json.decode(response);
    return (data as List)
        .map((json) => DeadlineDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
