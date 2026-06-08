import 'dart:convert';
import 'package:flutter/services.dart';
import 'package:injectable/injectable.dart';
import '../../../../core/storage/local_storage.dart';
import '../../../../core/utils/constants/app_constants.dart';
import '../models/user_dto.dart';
import '../models/login_dto.dart';

abstract class AuthLocalDataSource {
  Future<UserDto?> login(LoginDto loginDto);

  Future<bool> checkLoggedInUser();

  Future<void> setLoggedInUser({bool? isLoggedIn, UserDto? user});

  Future<UserDto?> getCachedUser();
}

@LazySingleton(as: AuthLocalDataSource)
class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  final LocalStorage _localStorage;

  const AuthLocalDataSourceImpl(this._localStorage);

  @override
  Future<UserDto?> login(LoginDto loginDto) async {
    final String response = await rootBundle.loadString('assets/db/auth.json');
    final data = json.decode(response) as List<dynamic>;

    final userJson =
        data.firstWhere(
              (user) =>
                  user['username'] == loginDto.username &&
                  user['password'] == loginDto.password,
              orElse: () => null,
            )
            as Map<String, dynamic>?;

    if (userJson != null) {
      return UserDto.fromJson(userJson);
    }
    return null;
  }

  @override
  Future<bool> checkLoggedInUser() async {
    final isUserLoggedIn =
        _localStorage.getBool(AppConstants.isUserLoggedIn) ?? false;
    return isUserLoggedIn;
  }

  @override
  Future<void> setLoggedInUser({bool? isLoggedIn, UserDto? user}) async {
    if (isLoggedIn != null) {
      await _localStorage.setBool(AppConstants.isUserLoggedIn, isLoggedIn);
    }

    if (user != null) {
      await _localStorage.setString(
        AppConstants.cachedUser,
        json.encode(user.toJson()),
      );
    } else if (isLoggedIn == false) {
      await _localStorage.remove(AppConstants.cachedUser);
    }
  }

  @override
  Future<UserDto?> getCachedUser() async {
    final userJson = _localStorage.getString(AppConstants.cachedUser);
    if (userJson != null) {
      try {
        return UserDto.fromJson(json.decode(userJson) as Map<String, dynamic>);
      } catch (_) {
        return null;
      }
    }
    return null;
  }
}
