/// Base exception class for all custom exceptions
abstract class AppException implements Exception {
  final String message;
  final String? code;
  
  const AppException(this.message, {this.code});
  
  @override
  String toString() => 'AppException: $message';
}

/// Network related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, {super.code});
}

/// Server related exceptions
class ServerException extends AppException {
  const ServerException(super.message, {super.code});
}

/// Cache related exceptions
class CacheException extends AppException {
  const CacheException(super.message, {super.code});
}

/// Authentication related exceptions
class AuthException extends AppException {
  const AuthException(super.message, {super.code});
}

/// Validation related exceptions
class ValidationException extends AppException {
  const ValidationException(super.message, {super.code});
}

/// Business logic related exceptions
class BusinessException extends AppException {
  const BusinessException(super.message, {super.code});
}
