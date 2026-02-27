class AppConstants {
  AppConstants._();

  static const String appName = 'TikTik';
  static const String appVersion = '1.0.0';

  // Feed
  static const int videoFeedPageSize = 10;
  static const int commentsPageSize = 20;
  static const int notificationsPageSize = 20;

  // Local Storage Keys
  static const String tokenKey = 'auth_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userIdKey = 'user_id';
  static const String themeKey = 'app_theme';

  // Video
  static const int maxVideoDurationSeconds = 60;
  static const int maxVideoSizeMb = 100;

  // Animations
  static const Duration shortAnimation = Duration(milliseconds: 200);
  static const Duration mediumAnimation = Duration(milliseconds: 350);
  static const Duration longAnimation = Duration(milliseconds: 500);

  // Assets
  static const String defaultAvatar = 'assets/images/default_avatar.png';
  static const String logoPath = 'assets/images/logo.png';
}
