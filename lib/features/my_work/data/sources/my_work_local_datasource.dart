import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../models/profile_summary_dto.dart';
import '../models/work_stats_dto.dart';
import '../models/current_task_dto.dart';
import '../models/completed_task_dto.dart';
import '../models/activity_timeline_dto.dart';

abstract class MyWorkLocalDataSource {
  Future<ProfileSummaryDto> getProfileSummary();
  Future<WorkStatsDto> getWorkStats();
  Future<List<CurrentTaskDto>> getCurrentTasks();
  Future<List<CompletedTaskDto>> getCompletedTasks();
  Future<List<ActivityTimelineDto>> getActivityTimeline();
}

@LazySingleton(as: MyWorkLocalDataSource)
class MyWorkLocalDataSourceImpl implements MyWorkLocalDataSource {
  @override
  Future<ProfileSummaryDto> getProfileSummary() async {
    final jsonString =
        await rootBundle.loadString('assets/json/profile_summary.json');
    final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
    return ProfileSummaryDto.fromJson(jsonData);
  }

  @override
  Future<WorkStatsDto> getWorkStats() async {
    final jsonString =
        await rootBundle.loadString('assets/json/work_stats.json');
    final jsonData = jsonDecode(jsonString) as Map<String, dynamic>;
    return WorkStatsDto.fromJson(jsonData);
  }

  @override
  Future<List<CurrentTaskDto>> getCurrentTasks() async {
    final jsonString =
        await rootBundle.loadString('assets/json/current_tasks.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => CurrentTaskDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<CompletedTaskDto>> getCompletedTasks() async {
    final jsonString =
        await rootBundle.loadString('assets/json/completed_tasks.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => CompletedTaskDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }

  @override
  Future<List<ActivityTimelineDto>> getActivityTimeline() async {
    final jsonString =
        await rootBundle.loadString('assets/json/activity_timeline.json');
    final jsonList = jsonDecode(jsonString) as List<dynamic>;
    return jsonList
        .map((json) => ActivityTimelineDto.fromJson(json as Map<String, dynamic>))
        .toList();
  }
}
