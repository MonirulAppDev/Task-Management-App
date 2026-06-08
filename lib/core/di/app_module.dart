import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:shared_preferences/shared_preferences.dart';
import '../network/api_client_factory.dart';
import '../network/auth_interceptor.dart';
import '../storage/local_storage.dart';

@module
abstract class AppModule {
  @preResolve
  Future<SharedPreferences> get prefs => SharedPreferences.getInstance();

  @lazySingleton
  LocalStorage localStorage(SharedPreferences prefs) => LocalStorageImpl(prefs);

  @lazySingleton
  Dio dio(LocalStorage localStorage) {
    return ApiClientFactory.create(
      baseUrl:
          'https://api.studiodhaka.com/v1', // Replace with your actual remote API base URL
      interceptors: [AuthInterceptor(localStorage)],
    );
  }
}
