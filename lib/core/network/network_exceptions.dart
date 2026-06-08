import 'dart:io';
import 'package:dio/dio.dart';

sealed class NetworkExceptions implements Exception {
  const NetworkExceptions();

  factory NetworkExceptions.getDioException(Object error) {
    if (error is Exception) {
      try {
        if (error is DioException) {
          switch (error.type) {
            case DioExceptionType.cancel:
              return const RequestCancelled();
            case DioExceptionType.connectionTimeout:
              return const ConnectionTimeout();
            case DioExceptionType.receiveTimeout:
              return const ReceiveTimeout();
            case DioExceptionType.sendTimeout:
              return const SendTimeout();
            case DioExceptionType.connectionError:
              return const NoInternetConnection();
            case DioExceptionType.badResponse:
              final statusCode = error.response?.statusCode;
              final responseData = error.response?.data;

              String? serverMessage;
              if (responseData is Map<String, dynamic>) {
                serverMessage =
                    responseData['message'] as String? ??
                    responseData['error'] as String?;
              }

              switch (statusCode) {
                case 400:
                  return BadRequest(
                    serverMessage ?? 'Bad request. Please verify your inputs.',
                  );
                case 401:
                  return UnauthorizedRequest(
                    serverMessage ??
                        'Unauthorized request. Please log in again.',
                  );
                case 403:
                  return UnauthorizedRequest(
                    serverMessage ??
                        'Access forbidden. You do not have permissions.',
                  );
                case 404:
                  return NotFound(
                    serverMessage ?? 'Requested resources not found.',
                  );
                case 409:
                  return Conflict(
                    serverMessage ??
                        'Conflict occurred. Resource state has changed.',
                  );
                case 422:
                  return UnprocessableEntity(
                    serverMessage ?? 'Validation failed. Please check inputs.',
                  );
                case 500:
                  return InternalServerError(
                    serverMessage ??
                        'Internal server error. Please try again later.',
                  );
                case 503:
                  return ServiceUnavailable(
                    serverMessage ?? 'Service temporarily unavailable.',
                  );
                default:
                  return DefaultError(
                    statusCode ?? 500,
                    serverMessage ?? 'Error occurred with code: $statusCode',
                  );
              }
            case DioExceptionType.badCertificate:
              return const BadCertificate();
            case DioExceptionType.unknown:
              if (error.error is SocketException) {
                return const NoInternetConnection();
              }
              return const UnexpectedError();
          }
        } else if (error is SocketException) {
          return const NoInternetConnection();
        } else {
          return const UnexpectedError();
        }
      } catch (_) {
        return const UnexpectedError();
      }
    } else {
      return const UnexpectedError();
    }
  }

  String get message => switch (this) {
    RequestCancelled() => 'Request was cancelled by user',
    ConnectionTimeout() => 'Connection timed out. Please retry.',
    SendTimeout() => 'Request transmission timed out.',
    ReceiveTimeout() => 'Response reception timed out.',
    NoInternetConnection() => 'No active internet connection found.',
    BadCertificate() =>
      'Secure connection validation failed (Bad Certificate).',
    BadRequest(serverMessage: final msg) => msg,
    UnauthorizedRequest(serverMessage: final msg) => msg,
    NotFound(serverMessage: final msg) => msg,
    Conflict(serverMessage: final msg) => msg,
    UnprocessableEntity(serverMessage: final msg) => msg,
    InternalServerError(serverMessage: final msg) => msg,
    ServiceUnavailable(serverMessage: final msg) => msg,
    DefaultError(serverMessage: final msg) => msg,
    UnexpectedError() => 'An unexpected system error occurred.',
  };
}

class RequestCancelled extends NetworkExceptions {
  const RequestCancelled();
}

class ConnectionTimeout extends NetworkExceptions {
  const ConnectionTimeout();
}

class SendTimeout extends NetworkExceptions {
  const SendTimeout();
}

class ReceiveTimeout extends NetworkExceptions {
  const ReceiveTimeout();
}

class NoInternetConnection extends NetworkExceptions {
  const NoInternetConnection();
}

class BadCertificate extends NetworkExceptions {
  const BadCertificate();
}

class BadRequest extends NetworkExceptions {
  final String serverMessage;
  const BadRequest(this.serverMessage);
}

class UnauthorizedRequest extends NetworkExceptions {
  final String serverMessage;
  const UnauthorizedRequest(this.serverMessage);
}

class NotFound extends NetworkExceptions {
  final String serverMessage;
  const NotFound(this.serverMessage);
}

class Conflict extends NetworkExceptions {
  final String serverMessage;
  const Conflict(this.serverMessage);
}

class UnprocessableEntity extends NetworkExceptions {
  final String serverMessage;
  const UnprocessableEntity(this.serverMessage);
}

class InternalServerError extends NetworkExceptions {
  final String serverMessage;
  const InternalServerError(this.serverMessage);
}

class ServiceUnavailable extends NetworkExceptions {
  final String serverMessage;
  const ServiceUnavailable(this.serverMessage);
}

class DefaultError extends NetworkExceptions {
  final int code;
  final String serverMessage;
  const DefaultError(this.code, this.serverMessage);
}

class UnexpectedError extends NetworkExceptions {
  const UnexpectedError();
}
