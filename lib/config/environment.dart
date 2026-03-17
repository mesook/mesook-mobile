class Environment {
  static const String apiUrl = String.fromEnvironment(
    'API_URL',
    defaultValue: 'https://api.example.com',
  );

  static const bool isProduction = bool.fromEnvironment('PRODUCTION', defaultValue: false);

  static const String appName = 'Mesook Mobile';
}