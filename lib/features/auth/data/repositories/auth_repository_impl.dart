import 'package:injectable/injectable.dart';
import '../../../../core/network/api_result.dart';
import '../../../../core/network/network_exceptions.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/repositories/auth_repository.dart';
import '../models/login_dto.dart';
import '../sources/auth_local_datasource.dart';

@LazySingleton(as: AuthRepository)
class AuthRepositoryImpl implements AuthRepository {
  final AuthLocalDataSource _localDataSource;

  AuthRepositoryImpl(this._localDataSource);

  @override
  Future<ApiResult<UserEntity>> login(LoginEntity loginEntity) async {
    try {
      final loginDto = LoginDto.fromEntity(loginEntity);

      final userDto = await _localDataSource.login(loginDto);

      if (userDto != null) {
        await _localDataSource.setLoggedInUser(
          isLoggedIn: true,
          user: userDto,
        );
        return ApiResult.success(userDto.toEntity());
      } else {
        return ApiResult.failure(
          const UnauthorizedRequest('Invalid username or password'),
        );
      }
    } catch (e) {
      return ApiResult.failure(NetworkExceptions.getDioException(e));
    }
  }

  @override
  Future<bool> isLoggedIn() async {
    return await _localDataSource.checkLoggedInUser();
  }

  @override
  Future<void> logout() async {
    await _localDataSource.setLoggedInUser(isLoggedIn: false);
  }

  @override
  Future<UserEntity?> getCachedUser() async {
    final userDto = await _localDataSource.getCachedUser();
    return userDto?.toEntity();
  }
}
