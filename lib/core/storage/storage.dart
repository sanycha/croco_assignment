import 'package:shared_preferences/shared_preferences.dart';

/// Lazy-initialized wrapper around shared preferences.
class Storage {
  late SharedPreferences _preferences;

  Future<void> ensureInitialized() async {
    _preferences = await SharedPreferences.getInstance();
  }

  SharedPreferences get preferences => _preferences;
}
