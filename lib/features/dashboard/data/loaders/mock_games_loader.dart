import 'dart:convert';

import 'package:crocobet/gen/assets.gen.dart';
import 'package:flutter/services.dart' show rootBundle;

class MockGamesLoader {
  static List<Map<String, dynamic>>? _cached;

  /// Loads the mock games JSON from assets and caches the parsed list.
  static Future<List<Map<String, dynamic>>> load() async {
    if (_cached != null) return _cached!;
    final raw = await rootBundle.loadString(Assets.json.games);
    final decoded = jsonDecode(raw) as List<dynamic>;
    _cached = decoded.whereType<Map<String, dynamic>>().toList(growable: false);
    return _cached!;
  }
}
