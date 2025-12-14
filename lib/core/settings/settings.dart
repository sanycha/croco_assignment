import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Simple wrapper for persisting app settings (e.g., biometrics flag).
class Settings {
  static const _biometricKey = 'biometric_enabled';
  final FlutterSecureStorage _storage;

  Settings({FlutterSecureStorage? storage})
      : _storage = storage ?? const FlutterSecureStorage();

  Future<bool> isBiometricEnabled() async {
    final value = await _storage.read(key: _biometricKey);
    return value == 'true';
  }

  Future<void> setBiometricEnabled(bool enabled) {
    return _storage.write(key: _biometricKey, value: enabled.toString());
  }
}
