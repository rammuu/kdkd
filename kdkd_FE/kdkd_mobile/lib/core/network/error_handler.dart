import 'package:dio/dio.dart';

sealed class ApiException implements Exception {
  final String message;
  final int? status;
  ApiException(this.message, {this.status});
}

class UnauthorizedException extends ApiException {
  UnauthorizedException(super.message, {super.status});
}

class ServerException extends ApiException {
  ServerException(super.message, {super.status});
}

class NetworkException extends ApiException {
  NetworkException(super.message, {super.status});
}

ApiException mapDioError(Object err) {
  if (err is! DioException) return NetworkException('Unexpected error');
  final status = err.response?.statusCode;
  final msg = (err.response?.data is Map)
      ? (err.response?.data['message']?.toString() ?? err.message)
      : err.message;
  if (status == 401) {
    return UnauthorizedException(msg ?? 'Unauthorized', status: status);
  }
  if (status != null && status >= 500) {
    return ServerException(msg ?? 'Server error', status: status);
  }
  return NetworkException(msg ?? 'Network error', status: status);
}
