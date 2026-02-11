class AppConstants {
  // API Configuration
  static const String baseUrl = 'http://localhost:8080';
  static const String apiVersion = '/api/v1';
  static const String apiBaseUrl = '$baseUrl$apiVersion';

  // Timeouts
  static const Duration connectTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);
  static const Duration sendTimeout = Duration(seconds: 30);

  // Storage Keys
  static const String accessTokenKey = 'access_token';
  static const String refreshTokenKey = 'refresh_token';
  static const String userKey = 'user';
  static const String tenantKey = 'tenant';
  static const String stationKey = 'station';

  // App Settings
  static const String appName = 'SenFuelHub';
  static const String appVersion = '1.0.0';

  // Pagination
  static const int defaultPageSize = 20;
  static const int maxPageSize = 100;

  // Cache Duration
  static const Duration cacheDuration = Duration(hours: 1);

  // Security
  static const int maxLoginAttempts = 3;
  static const Duration lockoutDuration = Duration(minutes: 15);

  // File sizes
  static const int maxFileSizeBytes = 5 * 1024 * 1024; // 5MB
  static const int maxImageSizeBytes = 2 * 1024 * 1024; // 2MB

  // Supported image formats
  static const List<String> supportedImageFormats = [
    'jpg',
    'jpeg',
    'png',
    'gif',
    'bmp',
  ];

  // Date formats
  static const String apiDateFormat = 'yyyy-MM-dd';
  static const String apiDateTimeFormat = 'yyyy-MM-ddTHH:mm:ss';
  static const String displayDateFormat = 'dd/MM/yyyy';
  static const String displayDateTimeFormat = 'dd/MM/yyyy HH:mm';

  // Validation
  static const int minPasswordLength = 8;
  static const int maxPasswordLength = 128;
  static const int maxUsernameLength = 50;
  static const int maxEmailLength = 100;

  // Network
  static const int retryAttempts = 3;
  static const Duration retryDelay = Duration(seconds: 2);

  // Location
  static const double defaultZoomLevel = 15.0;
  static const double maxZoomLevel = 20.0;
  static const double minZoomLevel = 2.0;

  // Notification channels
  static const String defaultNotificationChannel = 'default_channel';
  static const String transactionNotificationChannel = 'transaction_channel';
  static const String alertNotificationChannel = 'alert_channel';

  // Database
  static const String databaseName = 'senfuelhub.db';
  static const int databaseVersion = 1;

  // Themes
  static const String lightThemeKey = 'light';
  static const String darkThemeKey = 'dark';
  static const String systemThemeKey = 'system';

  // Languages
  static const String frenchLocale = 'fr';
  static const String englishLocale = 'en';

  // Error messages
  static const String genericErrorMessage = 'Une erreur est survenue';
  static const String networkErrorMessage = 'Erreur de connexion';
  static const String unauthorizedMessage = 'Non autorisé';
  static const String forbiddenMessage = 'Accès refusé';
  static const String notFoundMessage = 'Ressource introuvable';
  static const String serverErrorMessage = 'Erreur serveur';
}
