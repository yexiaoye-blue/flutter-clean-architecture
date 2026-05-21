import 'dart:io';

import 'package:core/core.dart';
import 'package:dio/dio.dart';

/// Dio Exception Mapper
final class DioExceptionMapper {
  const DioExceptionMapper._();

  /// Turns [DioException] to [AppException]
  static AppException fromDioExceptionToAppException(DioException e) {
    switch (e.type) {
      case .connectionTimeout:
      case .sendTimeout:
      case .receiveTimeout:
        return const TimeoutException();
      case .connectionError:
        return const NetworkException();
      case .badResponse:
        final statusCode = e.response?.statusCode;
        switch (statusCode) {
          case 401:
            return const UnauthorizedException();
          case 403:
            return const ForbiddenException();
          case 404:
            return const NotFoundException();
          case 409:
            return const ConflictException();
          case 500:
            return const ServerException();
          default:
            return const UnknownException();
        }
      case .cancel:
        return const RequestCancelledException();
      case .badCertificate:
        return const UnknownException();
      case .unknown:
        if (e.error is SocketException) {
          return const NetworkException();
        }
        return const UnknownException();
    }
  }
}
