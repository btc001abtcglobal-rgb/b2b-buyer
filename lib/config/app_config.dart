enum AppEnvironment { dev, qa, staging, prod }

class AppConfig {
  static late AppEnvironment _environment;
  static late String _baseUrl;
  static late String _apiKey;
  static late bool _enableLogging;
  static late int _timeoutSeconds;

  static AppEnvironment get environment => _environment;
  static String get baseUrl => _baseUrl;
  static String get apiKey => _apiKey;
  static bool get enableLogging => _enableLogging;
  static int get timeoutSeconds => _timeoutSeconds;

  static Future<void> initialize(AppEnvironment environment) async {
    _environment = environment;

    switch (environment) {
      case AppEnvironment.dev:
        _baseUrl = 'https://dev-api.b2bbuyer.com';
        _apiKey = 'dev_api_key_12345';
        _enableLogging = true;
        _timeoutSeconds = 30;
        break;
      case AppEnvironment.qa:
        _baseUrl = 'https://qa-api.b2bbuyer.com';
        _apiKey = 'qa_api_key_12345';
        _enableLogging = true;
        _timeoutSeconds = 30;
        break;
      case AppEnvironment.staging:
        _baseUrl = 'https://staging-api.b2bbuyer.com';
        _apiKey = 'staging_api_key_12345';
        _enableLogging = true;
        _timeoutSeconds = 30;
        break;
      case AppEnvironment.prod:
        _baseUrl = 'https://api.b2bbuyer.com';
        _apiKey = 'prod_api_key_12345';
        _enableLogging = false;
        _timeoutSeconds = 30;
        break;
    }
  }
}
