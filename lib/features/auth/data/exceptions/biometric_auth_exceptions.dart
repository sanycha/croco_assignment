/// Base exception type for biometric data source errors.
class BiometricDataSourceException implements Exception {
  final String message;

  const BiometricDataSourceException(this.message);
}

/// Thrown when a device lacks biometric hardware or support.
class BiometricNotAvailableException extends BiometricDataSourceException {
  const BiometricNotAvailableException(super.message);
}

/// Thrown when biometric authentication is attempted but not completed
/// successfully.
class BiometricFailedException extends BiometricDataSourceException {
  const BiometricFailedException(super.message);
}
