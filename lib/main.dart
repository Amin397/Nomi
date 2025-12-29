// این فایل برای backward compatibility نگه داشته شده
// لطفاً از main_dev.dart یا main_prod.dart استفاده کنید
// This file is kept for backward compatibility
// Please use main_dev.dart or main_prod.dart instead

import 'package:bestie/config/flavor_config.dart';
import 'package:bestie/main_common.dart';

void main() {
  // Default to production flavor when running main.dart directly
  FlavorConfig.initialize(
    flavor: Flavor.prod,
    name: 'prod',
    appName: 'KnwMe',
    baseUrl: 'https://api.knwme.app',
    enableLogging: false,
  );

  mainCommon();
}