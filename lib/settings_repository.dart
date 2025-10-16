import 'package:shared_preferences/shared_preferences.dart';
import 'package:flutter/material.dart';

class SettingsRepository {
  static const _kThemeMode = 'theme_mode'; // light | dark
  static const _kUserName = 'user_name';
  static const _kShowHints = 'show_hints';

  Future<({ThemeMode themeMode, String name, bool showHints})> load() async {
    final sp = await SharedPreferences.getInstance();
    final themeStr = sp.getString(_kThemeMode) ?? 'light';
    final theme = switch (themeStr) {
      'dark' => ThemeMode.dark,
      _ => ThemeMode.light,
    };
    final name = sp.getString(_kUserName) ?? '';
    final showHints = sp.getBool(_kShowHints) ?? true;
    return (themeMode: theme, name: name, showHints: showHints);
  }

  Future<void> saveTheme(ThemeMode mode) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kThemeMode, mode == ThemeMode.dark ? 'dark' : 'light');
  }

  Future<void> saveName(String name) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setString(_kUserName, name);
  }

  Future<void> saveShowHints(bool value) async {
    final sp = await SharedPreferences.getInstance();
    await sp.setBool(_kShowHints, value);
  }
}
