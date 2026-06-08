import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/usecases/usecase.dart';
import '../entities/login_entity.dart';
import '../entities/user_entity.dart';
import '../repositories/auth_repository.dart';

@lazySingleton
class LoginUseCase implements UseCase<ApiResult<UserEntity>, LoginEntity> {
  final AuthRepository _repository;

  LoginUseCase(this._repository);

  @override
  Future<ApiResult<UserEntity>> call(LoginEntity params) async {
    return await _repository.login(params);
  }
}
