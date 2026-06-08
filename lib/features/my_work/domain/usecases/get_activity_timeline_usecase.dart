import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/activity_timeline_entity.dart';
import '../repositories/my_work_repository.dart';

@lazySingleton
class GetActivityTimelineUseCase
    implements UseCase<ApiResult<List<ActivityTimelineEntity>>, NoParams> {
  final MyWorkRepository _repository;

  GetActivityTimelineUseCase(this._repository);

  @override
  Future<ApiResult<List<ActivityTimelineEntity>>> call(NoParams params) async {
    return await _repository.getActivityTimeline();
  }
}
