/// App Flavor Types
enum Flavor {
  dev,
  prod,
}

/// Flavor Configuration
/// This class holds all flavor-specific configurations
class FlavorConfig {
  final Flavor flavor;
  final String name;
  final String appName;
  final String baseUrl;
  final bool enableLogging;

  static FlavorConfig? _instance;

  FlavorConfig._internal({
    required this.flavor,
    required this.name,
    required this.appName,
    required this.baseUrl,
    required this.enableLogging,
  });

  /// Initialize the flavor configuration
  static void initialize({
    required Flavor flavor,
    required String name,
    required String appName,
    required String baseUrl,
    bool enableLogging = false,
  }) {
    _instance = FlavorConfig._internal(
      flavor: flavor,
      name: name,
      appName: appName,
      baseUrl: baseUrl,
      enableLogging: enableLogging,
    );
  }

  /// Get the current instance
  static FlavorConfig get instance {
    if (_instance == null) {
      throw Exception('FlavorConfig has not been initialized. '
          'Please call FlavorConfig.initialize() before accessing the instance.');
    }
    return _instance!;
  }

  /// Check if we have an instance
  static bool get hasInstance => _instance != null;

  /// Check if current flavor is dev
  static bool get isDev => _instance?.flavor == Flavor.dev;

  /// Check if current flavor is prod
  static bool get isProd => _instance?.flavor == Flavor.prod;

  @override
  String toString() {
    return 'FlavorConfig(flavor: $flavor, name: $name, appName: $appName, baseUrl: $baseUrl, enableLogging: $enableLogging)';
  }
}

