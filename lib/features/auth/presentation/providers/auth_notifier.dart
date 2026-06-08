import 'dart:math';

import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/di/injection_container.dart';
import '../../../../core/usecases/usecase.dart';
import '../../domain/entities/login_entity.dart';
import '../../domain/usecases/get_cached_user_usecase.dart';
import '../../domain/usecases/is_logged_in_usecase.dart';
import '../../domain/usecases/login_usecase.dart';
import '../../domain/usecases/logout_usecase.dart';
import 'auth_state.dart';

part 'auth_notifier.g.dart';

@riverpod
class AuthNotifier extends _$AuthNotifier {
  late final LoginUseCase _loginUseCase;
  late final LogoutUseCase _logoutUseCase;
  late final IsLoggedInUseCase _isLoggedInUseCase;
  late final GetCachedUserUseCase _getCachedUserUseCase;

  @override
  AuthState build() {
    _loginUseCase = getIt<LoginUseCase>();
    _logoutUseCase = getIt<LogoutUseCase>();
    _isLoggedInUseCase = getIt<IsLoggedInUseCase>();
    _getCachedUserUseCase = getIt<GetCachedUserUseCase>();

    Future.microtask(checkAuthStatus);

    return const AuthState();
  }

  Future<void> checkAuthStatus() async {
    state = state.copyWith(
      user: const AsyncValue.loading(),
      isLoggedIn: const AsyncValue.loading(),
    );

    final isLoggedIn = await _isLoggedInUseCase(const NoParams());

    if (isLoggedIn) {
      final userResult = await AsyncValue.guard(
        () => _getCachedUserUseCase(const NoParams()),
      );

      state = state.copyWith(
        user: userResult,
        isLoggedIn: AsyncValue.data(userResult.hasValue),
      );
    } else {
      state = state.copyWith(
        user: const AsyncValue.data(null),
        isLoggedIn: const AsyncValue.data(false),
      );
    }
  }

  Future<void> login() async {
    state = state.copyWith(user: const AsyncValue.loading());

    final result = await AsyncValue.guard(() async {
      final value = await _loginUseCase(state.loginEntity);

      return value.when(
        success: (data) => data,
        failure: (error) => throw error,
      );
    });

    state = state.copyWith(user: result);
  }

  Future<void> logout() async {
    state = state.copyWith(user: const AsyncValue.loading());
    await _logoutUseCase(const NoParams());
    state = const AuthState();
  }

  void setLoginEntity({final String? username, final String? password}) async {
    final currentLoginEntity = state.loginEntity;

    state = state.copyWith(
      loginEntity: currentLoginEntity.copyWith(
        username: username,
        password: password,
      ),
    );
  }
}
