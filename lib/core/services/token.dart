import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// Handles storing and caching the auth token in secure storage.
class Token {
  final String value;

  static const _tokenKeyInSecureStorage = 'auth_token';
  static String? _cachedToken;
  static bool _isInitialized = false;
  static final FlutterSecureStorage _storage = const FlutterSecureStorage();

  Token({required this.value}) {
    _cachedToken = value;
    _isInitialized = true;
    save(value);
  }

  static Future<void> save(String value) async {
    _cachedToken = value;
    _isInitialized = true;
    await _storage.write(key: _tokenKeyInSecureStorage, value: value);
  }

  static Future<String?> get take async {
    if (_isInitialized && _cachedToken != null) {
      return _cachedToken;
    }
    final token = await _storage.read(key: _tokenKeyInSecureStorage);
    if (token != null) {
      _cachedToken = token;
      _isInitialized = true;
    }
    return token;
  }

  static String? get cached => _isInitialized ? _cachedToken : null;

  static Future<void> destroy() async {
    _cachedToken = null;
    _isInitialized = false;
    await _storage.delete(key: _tokenKeyInSecureStorage);
  }
}
