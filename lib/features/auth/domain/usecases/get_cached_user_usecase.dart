import 'package:injectable/injectable.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class GetCachedUserUseCase implements UseCase<UserEntity?, NoParams> {
  final AuthRepository _repository;

  GetCachedUserUseCase(this._repository);

  @override
  Future<UserEntity?> call(NoParams params) async {
    return await _repository.getCachedUser();
  }
}
