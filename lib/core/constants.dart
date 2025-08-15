// lib/core/constants.dart
class AppConstants {
  // API Configuration
  static const String apiBaseUrl = 'http://localhost:5104/api/users';
  static const String apiKey = 'your-api-key-if-needed';

  // Local Storage Keys
  static const String authTokenKey = 'auth_token';
  static const String userDataKey = 'user_data';
  static const String themeModeKey = 'theme_mode';

  // App Constants
  static const String appName = 'Wine and Bubbles';
  static const String appVersion = '1.0.0';

  // Timeouts
  static const Duration apiTimeout = Duration(seconds: 30); // 30 seconds

  // Paginationa
  static const int defaultPageSize = 10;

  // Image Placeholders
  static const String winePlaceholder = 'assets/images/wine_placeholder.png';
  static const String profilePlaceholder = 'assets/images/profile_placeholder.png';

  // Animation Durations
  static const Duration animationDuration = Duration(milliseconds: 300);
  static const Duration splashDuration = Duration(seconds: 2);

  // File Extensions
  static const List<String> imageExtensions = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'bmp',
    'webp',
  ];

  static const List<String> videoExtensions = [
    'mp4',
    'mov',
    'avi',
    'wmv',
    'flv',
    'mkv',
  ];
}