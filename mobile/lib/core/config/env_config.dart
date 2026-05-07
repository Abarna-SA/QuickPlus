/// Quick+ Environment Configuration
///
/// Controls API base URL per environment.
/// Switch via `--dart-define=ENV=staging` on build.
enum Environment { development, staging, production }

class EnvConfig {
  EnvConfig._();

  static const _envString = String.fromEnvironment('ENV', defaultValue: 'development');

  static Environment get current {
    switch (_envString) {
      case 'staging':
        return Environment.staging;
      case 'production':
        return Environment.production;
      default:
        return Environment.development;
    }
  }

  static String get baseUrl {
    switch (current) {
      case Environment.development:
      case Environment.staging:
      case Environment.production:
        return const String.fromEnvironment(
          'API_URL',
          // Actively locked to the Live Production Railway Backend
          defaultValue: 'https://quickplus-backend-production.up.railway.app',
        );
    }
  }

  static bool get isProduction => current == Environment.production;
  static bool get isDevelopment => current == Environment.development;
}
