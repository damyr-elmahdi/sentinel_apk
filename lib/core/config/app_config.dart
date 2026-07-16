/// Backend endpoints. Point these at the Spring Boot deployment.
class AppConfig {
  AppConfig._();

  static const String apiBaseUrl = String.fromEnvironment(
    'API_BASE_URL',
    defaultValue: 'https://sentinel.example.com/api',
  );

  static const String wsUrl = String.fromEnvironment(
    'WS_URL',
    defaultValue: 'wss://sentinel.example.com/ws',
  );

  /// When true, every repository serves canned data instead of calling the
  /// real backend, and login is bypassed with a fake operator session.
  /// Run with `flutter run --dart-define=DEMO_MODE=true` to preview the app
  /// without a backend.
  static const bool demoMode = bool.fromEnvironment('DEMO_MODE');
}
