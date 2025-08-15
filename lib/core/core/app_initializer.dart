// lib/core/app_initializer.dart
import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

import 'package:wine_bubbles_now/core/constants.dart';
import 'package:wine_bubbles_now/core/theme.dart';

class AppInitializer {
  static Future<void> initialize() async {
    WidgetsFlutterBinding.ensureInitialized();

    // Initialize shared preferences
    final prefs = await SharedPreferences.getInstance();

    // Initialize theme mode
    final themeModeIndex = prefs.getInt(AppConstants.themeModeKey);
    if (themeModeIndex != null) {
      ThemeProvider().setThemeMode(ThemeMode.values[themeModeIndex]);
    }

    // Other initialization tasks can be added here
    // - Firebase initialization
    // - Analytics setup
    // - Crash reporting setup
    // - etc.
  }
}