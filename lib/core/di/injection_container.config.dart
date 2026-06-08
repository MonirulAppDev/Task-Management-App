// GENERATED CODE - DO NOT MODIFY BY HAND
// dart format width=80

// **************************************************************************
// InjectableConfigGenerator
// **************************************************************************

// ignore_for_file: type=lint
// coverage:ignore-file

// ignore_for_file: no_leading_underscores_for_library_prefixes
import 'package:dio/dio.dart' as _i361;
import 'package:get_it/get_it.dart' as _i174;
import 'package:injectable/injectable.dart' as _i526;
import 'package:shared_preferences/shared_preferences.dart' as _i460;

import '../../features/auth/data/repositories/auth_repository_impl.dart'
    as _i153;
import '../../features/auth/data/sources/auth_api_client.dart' as _i308;
import '../../features/auth/data/sources/auth_local_datasource.dart' as _i786;
import '../../features/auth/domain/repositories/auth_repository.dart' as _i787;
import '../../features/auth/domain/usecases/get_cached_user_usecase.dart'
    as _i389;
import '../../features/auth/domain/usecases/is_logged_in_usecase.dart' as _i48;
import '../../features/auth/domain/usecases/login_usecase.dart' as _i188;
import '../../features/auth/domain/usecases/logout_usecase.dart' as _i48;
import '../../features/dashboard/data/repositories/dashboard_repository_impl.dart'
    as _i509;
import '../../features/dashboard/data/sources/dashboard_local_datasource.dart'
    as _i1006;
import '../../features/dashboard/domain/repositories/dashboard_repository.dart'
    as _i665;
import '../../features/dashboard/domain/usecases/get_activities_usecase.dart'
    as _i318;
import '../../features/dashboard/domain/usecases/get_dashboard_stats_usecase.dart'
    as _i765;
import '../../features/dashboard/domain/usecases/get_deadlines_usecase.dart'
    as _i91;
import '../../features/dashboard/domain/usecases/get_disciplines_usecase.dart'
    as _i453;
import '../../features/dashboard/domain/usecases/get_my_projects_usecase.dart'
    as _i486;
import '../../features/dashboard/domain/usecases/get_my_tasks_usecase.dart'
    as _i585;
import '../../features/dashboard/domain/usecases/get_task_distribution_usecase.dart'
    as _i764;
import '../../features/my_work/data/repositories/my_work_repository_impl.dart'
    as _i345;
import '../../features/my_work/data/sources/my_work_local_datasource.dart'
    as _i271;
import '../../features/my_work/domain/repositories/my_work_repository.dart'
    as _i481;
import '../../features/my_work/domain/usecases/get_activity_timeline_usecase.dart'
    as _i772;
import '../../features/my_work/domain/usecases/get_completed_tasks_usecase.dart'
    as _i937;
import '../../features/my_work/domain/usecases/get_current_tasks_usecase.dart'
    as _i777;
import '../../features/my_work/domain/usecases/get_profile_summary_usecase.dart'
    as _i489;
import '../../features/my_work/domain/usecases/get_work_stats_usecase.dart'
    as _i430;
import '../../features/projects/data/repositories/projects_repository_impl.dart'
    as _i1064;
import '../../features/projects/data/sources/projects_local_datasource.dart'
    as _i946;
import '../../features/projects/domain/repositories/projects_repository.dart'
    as _i490;
import '../../features/projects/domain/usecases/get_project_details_usecase.dart'
    as _i372;
import '../../features/projects/domain/usecases/get_projects_usecase.dart'
    as _i393;
import '../../features/projects/domain/usecases/update_project_details_usecase.dart'
    as _i730;
import '../storage/local_storage.dart' as _i329;
import 'app_module.dart' as _i460;

extension GetItInjectableX on _i174.GetIt {
  // initializes the registration of main-scope dependencies inside of GetIt
  Future<_i174.GetIt> init({
    String? environment,
    _i526.EnvironmentFilter? environmentFilter,
  }) async {
    final gh = _i526.GetItHelper(this, environment, environmentFilter);
    final appModule = _$AppModule();
    await gh.factoryAsync<_i460.SharedPreferences>(
      () => appModule.prefs,
      preResolve: true,
    );
    gh.lazySingleton<_i329.LocalStorage>(
      () => appModule.localStorage(gh<_i460.SharedPreferences>()),
    );
    gh.lazySingleton<_i361.Dio>(() => appModule.dio(gh<_i329.LocalStorage>()));
    gh.lazySingleton<_i786.AuthLocalDataSource>(
      () => _i786.AuthLocalDataSourceImpl(gh<_i329.LocalStorage>()),
    );
    gh.lazySingleton<_i946.ProjectsLocalDataSource>(
      () => _i946.ProjectsLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i308.AuthApiClient>(
      () => _i308.AuthApiClient(gh<_i361.Dio>()),
    );
    gh.lazySingleton<_i1006.DashboardLocalDataSource>(
      () => _i1006.DashboardLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i271.MyWorkLocalDataSource>(
      () => _i271.MyWorkLocalDataSourceImpl(),
    );
    gh.lazySingleton<_i787.AuthRepository>(
      () => _i153.AuthRepositoryImpl(gh<_i786.AuthLocalDataSource>()),
    );
    gh.lazySingleton<_i490.ProjectsRepository>(
      () => _i1064.ProjectsRepositoryImpl(gh<_i946.ProjectsLocalDataSource>()),
    );
    gh.lazySingleton<_i665.DashboardRepository>(
      () =>
          _i509.DashboardRepositoryImpl(gh<_i1006.DashboardLocalDataSource>()),
    );
    gh.lazySingleton<_i372.GetProjectDetailsUseCase>(
      () => _i372.GetProjectDetailsUseCase(gh<_i490.ProjectsRepository>()),
    );
    gh.lazySingleton<_i393.GetProjectsUseCase>(
      () => _i393.GetProjectsUseCase(gh<_i490.ProjectsRepository>()),
    );
    gh.factory<_i730.UpdateProjectDetailsUseCase>(
      () => _i730.UpdateProjectDetailsUseCase(gh<_i490.ProjectsRepository>()),
    );
    gh.lazySingleton<_i318.GetActivitiesUseCase>(
      () => _i318.GetActivitiesUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i765.GetDashboardStatsUseCase>(
      () => _i765.GetDashboardStatsUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i91.GetDeadlinesUseCase>(
      () => _i91.GetDeadlinesUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i453.GetDisciplinesUseCase>(
      () => _i453.GetDisciplinesUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i486.GetMyProjectsUseCase>(
      () => _i486.GetMyProjectsUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i585.GetMyTasksUseCase>(
      () => _i585.GetMyTasksUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i764.GetTaskDistributionUseCase>(
      () => _i764.GetTaskDistributionUseCase(gh<_i665.DashboardRepository>()),
    );
    gh.lazySingleton<_i481.MyWorkRepository>(
      () => _i345.MyWorkRepositoryImpl(gh<_i271.MyWorkLocalDataSource>()),
    );
    gh.lazySingleton<_i389.GetCachedUserUseCase>(
      () => _i389.GetCachedUserUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i48.IsLoggedInUseCase>(
      () => _i48.IsLoggedInUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i188.LoginUseCase>(
      () => _i188.LoginUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i48.LogoutUseCase>(
      () => _i48.LogoutUseCase(gh<_i787.AuthRepository>()),
    );
    gh.lazySingleton<_i772.GetActivityTimelineUseCase>(
      () => _i772.GetActivityTimelineUseCase(gh<_i481.MyWorkRepository>()),
    );
    gh.lazySingleton<_i937.GetCompletedTasksUseCase>(
      () => _i937.GetCompletedTasksUseCase(gh<_i481.MyWorkRepository>()),
    );
    gh.lazySingleton<_i777.GetCurrentTasksUseCase>(
      () => _i777.GetCurrentTasksUseCase(gh<_i481.MyWorkRepository>()),
    );
    gh.lazySingleton<_i489.GetProfileSummaryUseCase>(
      () => _i489.GetProfileSummaryUseCase(gh<_i481.MyWorkRepository>()),
    );
    gh.lazySingleton<_i430.GetWorkStatsUseCase>(
      () => _i430.GetWorkStatsUseCase(gh<_i481.MyWorkRepository>()),
    );
    return this;
  }
}

class _$AppModule extends _i460.AppModule {}
