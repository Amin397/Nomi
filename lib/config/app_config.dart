import 'flavor_config.dart';

/// App Configuration Constants
/// Use these values throughout the app instead of hardcoding
class AppConfig {
  // Private constructor to prevent instantiation
  AppConfig._();

  /// Get the base URL based on current flavor
  static String get baseUrl => FlavorConfig.instance.baseUrl;

  /// Get the app name based on current flavor
  static String get appName => FlavorConfig.instance.appName;

  /// Check if logging is enabled
  static bool get enableLogging => FlavorConfig.instance.enableLogging;

  /// Get current flavor
  static Flavor get flavor => FlavorConfig.instance.flavor;

  /// Check if app is in development mode
  static bool get isDevelopment => FlavorConfig.isDev;

  /// Check if app is in production mode
  static bool get isProduction => FlavorConfig.isProd;
}

