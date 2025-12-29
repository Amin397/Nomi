import 'package:bestie/config/flavor_config.dart';
import 'package:bestie/main_common.dart';

void main() {
  FlavorConfig.initialize(
    flavor: Flavor.prod,
    name: 'prod',
    appName: 'KnwMe',
    baseUrl: 'https://api.knwme.app', // آدرس API برای محیط پروداکشن
    enableLogging: false,
  );

  mainCommon();
}

