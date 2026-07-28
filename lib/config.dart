class EnvironmentConfig {
  static const isDev = bool.fromEnvironment('IS_DEV', defaultValue: false);
  static const backEndUrl = String.fromEnvironment(
    'BACK_END_URL',
    defaultValue: 'http://52.79.144.135:8080/',
  );
  static const String googleServerClientId = String.fromEnvironment(
    'GOOGLE_SERVER_CLIENT_ID',
    defaultValue:
        "440642122436-ls6fndhclandnnhlt9m42ikjdin7hgc1.apps.googleusercontent.com",
  );
}
