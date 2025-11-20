import 'package:equatable/equatable.dart';

/// Base failure class for error handling
abstract class Failure extends Equatable {
  final String message;
  final String? code;
  
  const Failure(this.message, {this.code});
  
  @override
  List<Object?> get props => [message, code];
}

/// Network related failures
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, {super.code});
}

/// Server related failures
class ServerFailure extends Failure {
  const ServerFailure(super.message, {super.code});
}

/// Cache related failures
class CacheFailure extends Failure {
  const CacheFailure(super.message, {super.code});
}

/// Authentication related failures
class AuthFailure extends Failure {
  const AuthFailure(super.message, {super.code});
}

/// Validation related failures
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, {super.code});
}

/// Business logic related failures
class BusinessFailure extends Failure {
  const BusinessFailure(super.message, {super.code});
}

/// Unknown/Generic failures
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, {super.code});
}
