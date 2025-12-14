import '../repositories/auth_repository.dart';

/// Use case: check if biometrics are available on the device.
class CheckBiometricAvailability {
  final AuthRepository _repository;

  CheckBiometricAvailability(this._repository);

  /// Checks if device supports biometrics.
  Future<bool> call() => _repository.canUseBiometrics();
}
