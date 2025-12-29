import 'package:bestie/config/flavor_config.dart';
import 'package:bestie/main_common.dart';

void main() {
  FlavorConfig.initialize(
    flavor: Flavor.dev,
    name: 'dev',
    appName: 'KnwMe Dev',
    baseUrl: 'https://dev-api.knwme.app', // آدرس API برای محیط توسعه
    enableLogging: true,
  );

  mainCommon();
}

