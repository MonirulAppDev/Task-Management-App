import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/entities/user_entity.dart';

class AuthState {
  final AsyncValue<UserEntity?> user;
  final AsyncValue<bool> isLoggedIn;
  final LoginEntity loginEntity;

  const AuthState({
    this.user = const AsyncValue.data(null),
    this.isLoggedIn = const AsyncValue.loading(),
    this.loginEntity = const LoginEntity(username: '', password: ''),
  });

  AuthState copyWith({
    AsyncValue<UserEntity?>? user,
    AsyncValue<bool>? isLoggedIn,
    LoginEntity? loginEntity,
  }) => AuthState(
    user: user ?? this.user,
    isLoggedIn: isLoggedIn ?? this.isLoggedIn,
    loginEntity: loginEntity ?? this.loginEntity,
  );
}
