/// Base exception for mock auth data source errors.
class AuthDataSourceException implements Exception {
  final String message;

  const AuthDataSourceException(this.message);
}

/// Thrown when supplied credentials don't match the expected demo values.
class InvalidCredentialsException extends AuthDataSourceException {
  const InvalidCredentialsException(super.message);
}

/// Thrown when simulating a temporary server-side failure.
class AuthServerException extends AuthDataSourceException {
  const AuthServerException(super.message);
}
