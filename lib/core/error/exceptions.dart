class ServerException implements Exception {
  final String message;
  
  const ServerException(this.message);
  
  @override
  String toString() => 'ServerException: $message';
}

class BadRequestException extends ServerException {
  const BadRequestException(super.message);
  
  @override
  String toString() => 'BadRequestException: $message';
}

class UnauthorizedException extends ServerException {
  const UnauthorizedException(super.message);
  
  @override
  String toString() => 'UnauthorizedException: $message';
}

class ForbiddenException extends ServerException {
  const ForbiddenException(super.message);
  
  @override
  String toString() => 'ForbiddenException: $message';
}

class NotFoundException extends ServerException {
  const NotFoundException(super.message);
  
  @override
  String toString() => 'NotFoundException: $message';
}

class ValidationException extends ServerException {
  final List<dynamic> errors;
  
  const ValidationException(super.message, this.errors);
  
  @override
  String toString() => 'ValidationException: $message';
}

class CacheException implements Exception {
  final String message;
  
  const CacheException(this.message);
  
  @override
  String toString() => 'CacheException: $message';
}
