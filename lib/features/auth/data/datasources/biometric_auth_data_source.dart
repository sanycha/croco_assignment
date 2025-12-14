import 'package:crocobet/features/auth/data/loaders/mock_user_loader.dart';
import 'package:crocobet/features/auth/data/exceptions/biometric_auth_exceptions.dart';

import 'package:flutter/services.dart';
import 'package:local_auth/local_auth.dart';

import '../models/user_model.dart';

/// Handles biometric availability checks and authentication via platform/local_auth.
class BiometricAuthDataSource {
  BiometricAuthDataSource(this._localAuthentication);

  final LocalAuthentication _localAuthentication;
  static const _channel = MethodChannel('com.crocobet.biometric');

  /// Checks native channel first, then local_auth capabilities.
  Future<bool> isBiometricAvailable() async {
    try {
      final status = await _channel.invokeMethod<String>('getBiometricStatus');
      if (status == 'touch_id_available') return true;

      final hasFingerprint = await _channel.invokeMethod<bool>(
        'hasFingerprintSupport',
      );
      if (hasFingerprint == true) return true;
    } catch (_) {
      // Fall back to local_auth below
    }

    final canCheck = await _localAuthentication.canCheckBiometrics;
    final isSupported = await _localAuthentication.isDeviceSupported();
    return canCheck || isSupported;
  }

  /// Prompts biometric authentication and returns the mock user on success.
  /// Throws [BiometricNotAvailableException] or [BiometricFailedException] on failure.
  Future<UserModel> authenticate() async {
    final available = await isBiometricAvailable();
    if (!available) {
      throw const BiometricNotAvailableException(
        'No biometric hardware available on this device.',
      );
    }

    try {
      // Delegate to local_auth for the actual platform prompt.
      final didAuthenticate = await _localAuthentication.authenticate(
        localizedReason: 'Login securely with biometrics',
        options: const AuthenticationOptions(
          biometricOnly: true,
          stickyAuth: true,
        ),
      );

      if (!didAuthenticate) {
        throw const BiometricFailedException(
          'Biometric authentication failed.',
        );
      }

      // Fake data
      return MockUserLoader.load();
    } on BiometricFailedException {
      rethrow;
    } catch (_) {
      throw const BiometricFailedException(
        'Unable to complete biometric authentication.',
      );
    }
  }
}
