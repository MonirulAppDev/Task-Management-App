import 'package:dio/dio.dart';
import '../storage/local_storage.dart';

class AuthInterceptor extends Interceptor {
  final LocalStorage _localStorage;

  // Storage key for authentication token
  static const String tokenKey = 'auth_token';

  const AuthInterceptor(this._localStorage);

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    // Add standard headers
    options.headers['Accept'] = 'application/json';

    // Fetch and inject bearer auth token if present
    final token = _localStorage.getString(tokenKey);
    if (token != null && token.isNotEmpty) {
      options.headers['Authorization'] = 'Bearer $token';
    }

    return handler.next(options);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    // Premium feature: Intercept 401 Unauthorized errors to trigger logout or token refresh
    if (err.response?.statusCode == 401) {
      // You can trigger an event or clear local storage here
      // _localStorage.remove(tokenKey);
    }

    return handler.next(err);
  }
}
