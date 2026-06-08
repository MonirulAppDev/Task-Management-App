import '../../../../core/network/api_result.dart';
import '../entities/user_entity.dart';
import '../entities/login_entity.dart';

abstract class AuthRepository {
  /// Contract for user authentication
  Future<ApiResult<UserEntity>> login(LoginEntity loginEntity);

  Future<bool> isLoggedIn();

  Future<void> logout();

  Future<UserEntity?> getCachedUser();
}
