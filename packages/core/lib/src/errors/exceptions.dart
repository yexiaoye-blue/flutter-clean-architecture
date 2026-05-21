// ignore_for_file: public_member_api_docs

// Base Exception
sealed class AppException implements Exception {
  const AppException();
}

/// Network related exceptions
final class NetworkException extends AppException {
  const NetworkException();
}

final class UnauthorizedException extends AppException {
  const UnauthorizedException();
}

final class ForbiddenException extends AppException {
  const ForbiddenException();
}

final class NotFoundException extends AppException {
  const NotFoundException();
}

final class ConflictException extends AppException {
  const ConflictException();
}

final class TimeoutException extends AppException {
  const TimeoutException();
}

final class BadRequestException extends AppException {
  const BadRequestException();
}

final class RequestCancelledException extends AppException {
  const RequestCancelledException();
}

final class CacheException extends AppException {
  const CacheException();
}

final class ServerException extends AppException {
  const ServerException();
}

final class UnknownException extends AppException {
  const UnknownException();
}
