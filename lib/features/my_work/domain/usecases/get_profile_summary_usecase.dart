import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/profile_summary_entity.dart';
import '../repositories/my_work_repository.dart';

@lazySingleton
class GetProfileSummaryUseCase
    implements UseCase<ApiResult<ProfileSummaryEntity>, NoParams> {
  final MyWorkRepository _repository;

  GetProfileSummaryUseCase(this._repository);

  @override
  Future<ApiResult<ProfileSummaryEntity>> call(NoParams params) async {
    return await _repository.getProfileSummary();
  }
}
