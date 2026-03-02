enum Environment { development, staging, production }

class AppConfig {
  static Environment environment = Environment.development;

  static String get apiBaseUrl {
    switch (environment) {
      case Environment.development:
        return 'https://api-dev.episcope.org/v1';
      case Environment.staging:
        return 'https://api-staging.episcope.org/v1';
      case Environment.production:
        return 'https://api.episcope.org/v1';
    }
  }

  static bool get isDebugMode => environment == Environment.development;
}
