import 'package:crocobet/core/errors/failure.dart';

/// Domain failures for authentication flows.
class AuthFailure extends Failure {
  const AuthFailure._(super.message);

  /// Credential mismatch.
  const AuthFailure.invalidCredentials()
      : this._('Username or password does not match.');

  /// Generic server-side failure.
  const AuthFailure.server([String message = 'Server error. Try again.'])
      : this._(message);

  /// Device cannot perform biometric auth.
  const AuthFailure.biometricUnavailable()
      : this._('Biometric authentication is not available on this device.');

  /// Biometric attempt failed.
  const AuthFailure.biometricFailed([
    String message = 'Biometric authentication failed.',
  ]) : this._(message);
}
