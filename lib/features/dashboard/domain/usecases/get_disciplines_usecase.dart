import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/discipline_entity.dart';
import '../repositories/dashboard_repository.dart';

@lazySingleton
class GetDisciplinesUseCase
    implements UseCase<ApiResult<List<DisciplineEntity>>, NoParams> {
  final DashboardRepository _repository;

  GetDisciplinesUseCase(this._repository);

  @override
  Future<ApiResult<List<DisciplineEntity>>> call(NoParams params) async {
    return await _repository.getDisciplines();
  }
}
