import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

class ThemeController {
  final SharedPreferences _prefs;
  late final ValueNotifier<ThemeMode> themeModeNotifier;
  static const String _themeKey = 'isDarkMode';

  ThemeController(this._prefs) {
    // Carrega do storage ou adota dark como padrao
    final isDark = _prefs.getBool(_themeKey) ?? true;
    themeModeNotifier = ValueNotifier(isDark ? ThemeMode.dark : ThemeMode.light);
  }

  void toggleTheme() {
    final isCurrentlyDark = themeModeNotifier.value == ThemeMode.dark;
    final newMode = isCurrentlyDark ? ThemeMode.light : ThemeMode.dark;
    
    // Atualiza memoria (ui reflete)
    themeModeNotifier.value = newMode;
    
    // Persiste no storage async
    _prefs.setBool(_themeKey, newMode == ThemeMode.dark);
  }
}
