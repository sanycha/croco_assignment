import 'dart:convert';

import 'package:crocobet/core/storage/storage.dart';
import 'package:crocobet/features/auth/data/models/user_model.dart';

/// Persists and retrieves the cached user using shared preferences.
class UserLocalDataSource {
  static const _userKey = 'cached_user';
  final Storage storage;

  UserLocalDataSource(this.storage);

  /// Saves the given user to local storage.
  Future<void> saveUser(UserModel user) async {
    final raw = jsonEncode(user.toJson());
    await storage.preferences.setString(_userKey, raw);
  }

  /// Reads a cached user, returning null if missing or malformed.
  Future<UserModel?> readUser() async {
    final raw = storage.preferences.getString(_userKey);
    if (raw == null) return null;
    try {
      return UserModel.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null;
    }
  }

  /// Clears any cached user data.
  Future<void> clear() async {
    await storage.preferences.remove(_userKey);
  }
}
