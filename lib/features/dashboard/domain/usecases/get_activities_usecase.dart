import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/activity_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetActivitiesUseCase
    implements UseCase<ApiResult<List<ActivityEntity>>, NoParams> {
  final DashboardRepository _repository;

  GetActivitiesUseCase(this._repository);

  @override
  Future<ApiResult<List<ActivityEntity>>> call(NoParams params) async {
    return await _repository.getActivities();
  }
}
