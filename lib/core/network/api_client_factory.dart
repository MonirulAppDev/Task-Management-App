import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';

class ApiClientFactory {
  const ApiClientFactory._();

  /// Creates a [Dio] HTTP client with configured interceptors, timeouts, and logging.
  static Dio create({
    required String baseUrl,
    List<Interceptor> interceptors = const [],
    Duration timeout = const Duration(seconds: 20),
  }) {
    final dio = Dio(
      BaseOptions(
        baseUrl: baseUrl,
        connectTimeout: timeout,
        receiveTimeout: timeout,
        sendTimeout: timeout,
        contentType: Headers.jsonContentType,
        responseType: ResponseType.json,
      ),
    );

    // Register active interceptors
    dio.interceptors.addAll(interceptors);

    // Attach basic console logger for development mode
    if (kDebugMode) {
      dio.interceptors.add(
        LogInterceptor(
          requestHeader: true,
          requestBody: true,
          responseHeader: false,
          responseBody: true,
          error: true,
        ),
      );
    }

    return dio;
  }
}
