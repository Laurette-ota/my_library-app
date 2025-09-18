import 'package:flutter/cupertino.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Persiste le thème sombre/clair.
class ThemeService {
  static const _key = 'isDark';

  static Future<bool> loadTheme() async =>
      (await SharedPreferences.getInstance()).getBool(_key) ?? false;

  static Future<void> saveTheme(bool isDark) async =>
      (await SharedPreferences.getInstance()).setBool(_key, isDark);
}
class ThemeNotifier with ChangeNotifier {
  bool _isDark = false;

  bool get isDark => _isDark;

  void toggle() {
    _isDark = !_isDark;
    notifyListeners();
  }
}