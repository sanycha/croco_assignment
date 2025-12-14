import 'dart:convert';

import 'package:crocobet/features/auth/data/models/user_model.dart';
import 'package:crocobet/gen/assets.gen.dart';
import 'package:flutter/services.dart' show rootBundle;

/// Loads a mock user from assets for demo authentication flows.
class MockUserLoader {
  static UserModel? _cached;

  /// Loads and caches mock user JSON from assets.
  static Future<UserModel> load() async {
    if (_cached != null) return _cached!;
    final raw = await rootBundle.loadString(Assets.json.user);
    _cached = UserModel.fromJson(jsonDecode(raw));
    return _cached!;
  }
}
