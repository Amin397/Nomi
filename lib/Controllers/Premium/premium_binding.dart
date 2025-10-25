import 'package:bestie/Controllers/Premium/premium_controller.dart';
import 'package:bestie/Utils/ApiServices/premium_service.dart';
import 'package:get/get.dart';

class PremiumBinding extends Bindings{
  @override
  void dependencies() {
    Get.lazyPut(() => PremiumService());
    Get.lazyPut(() => PremiumController(Get.find<PremiumService>()));
  }
}